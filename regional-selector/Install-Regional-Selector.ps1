# Cosmic Rosetta regional selector. Windows PowerShell 5.1+; no administrative
# elevation, download, external program execution, or assembly loading.
[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][string]$GameDirectory,[switch]$Restore)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

function ConvertFrom-HexBytes([string]$Hex) {
    if ($Hex -notmatch '\A(?:[0-9a-fA-F]{2})+\z') { throw 'Invalid hexadecimal byte sequence' }
    $bytes=New-Object byte[] ($Hex.Length/2)
    for($i=0;$i -lt $bytes.Length;$i++) { $bytes[$i]=[Convert]::ToByte($Hex.Substring(2*$i,2),16) }
    return ,$bytes
}
function Get-HexBytes([byte[]]$Bytes) { [BitConverter]::ToString($Bytes).Replace('-','') }
function Get-BytesSHA256([byte[]]$Bytes) {
    $sha=[Security.Cryptography.SHA256]::Create()
    try { Get-HexBytes ($sha.ComputeHash($Bytes)) } finally { $sha.Dispose() }
}
function Read-RegularFile([string]$Path) {
    $item=Get-Item -LiteralPath $Path -Force
    if($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw "Expected an ordinary file, not a link or directory: $Path"
    }
    return ,([IO.File]::ReadAllBytes($Path))
}
function Assert-OrdinaryDirectory([string]$Path) {
    $item=Get-Item -LiteralPath $Path -Force
    if(!$item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw "Expected an ordinary directory: $Path"
    }
}
function Test-ExpectedHash([byte[]]$Bytes,[string]$Expected,[string]$Description) {
    if((Get-BytesSHA256 $Bytes) -ne $Expected) { throw "Hash mismatch: $Description" }
}
function Save-NewFile([string]$Path,[byte[]]$Bytes) {
    # Exclusive creation: never overwrite an existing backup or staging file.
    $stream=[IO.File]::Open($Path,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
    try { $stream.Write($Bytes,0,$Bytes.Length); $stream.Flush($true) } finally { $stream.Dispose() }
}
function Replace-CheckedFile([string]$Path,[byte[]]$Bytes,[string]$ExpectedCurrentHash) {
    # Stage on the same volume; verify before atomically replacing one file.
    # A two-assembly update is not globally atomic; callers handle rollback.
    $stage=Join-Path (Split-Path -Parent $Path) ('.rosetta-'+[Guid]::NewGuid().ToString('N')+'.tmp')
    try {
        Save-NewFile $stage $Bytes
        Test-ExpectedHash (Read-RegularFile $stage) (Get-BytesSHA256 $Bytes) $stage
        Test-ExpectedHash (Read-RegularFile $Path) $ExpectedCurrentHash $Path
        # Use Windows' atomic per-file replacement operation. File.Replace with a
        # null backup argument may be marshalled as an empty string by PS 5.1.
        # A unique same-directory backup name avoids that ambiguity.
        $swap=$stage+'.previous'
        [IO.File]::Replace($stage,$Path,$swap)
        Test-ExpectedHash (Read-RegularFile $Path) (Get-BytesSHA256 $Bytes) $Path
        # If replacement or verification failed, leave any intermediate
        # backup for recovery rather than silently deleting useful evidence.
        if(Test-Path -LiteralPath $swap -PathType Leaf) { Remove-Item -LiteralPath $swap -Force -Confirm:$false }
    } finally {
        if(Test-Path -LiteralPath $stage -PathType Leaf) { Remove-Item -LiteralPath $stage -Force -Confirm:$false }
    }
}
function Read-Recipe([string]$Path) {
    # This release supports exactly these two assembly names. A future port
    # must intentionally revise this allowlist and its tests.
    $raw=ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath $Path)
    $recipe=@($raw)
    if($recipe.Count -ne 2) { throw 'Expected exactly two assembly records' }
    $seen=@{}
    foreach($entry in $recipe) {
        if($entry.File -cnotin @('Power.dll','Solar2.Core.dll') -or $seen.ContainsKey($entry.File)) {
            throw 'Unexpected or duplicate assembly target'
        }
        $seen[$entry.File]=$true
        if($entry.OriginalSHA256 -notmatch '\A[0-9a-fA-F]{64}\z' -or
           $entry.PatchedSHA256 -notmatch '\A[0-9a-fA-F]{64}\z' -or
           $entry.OriginalSHA256 -eq $entry.PatchedSHA256) { throw 'Invalid or identical assembly fingerprints' }
        $changes=@($entry.Changes)
        if(!$changes.Count) { throw 'Assembly has no changes' }
        $end=0
        foreach($change in ($changes | Sort-Object Offset)) {
            $offsetText=[string]$change.Offset
            if($offsetText -notmatch '\A\d+\z') { throw 'Invalid patch offset' }
            $offset=[long]$change.Offset
            $before=ConvertFrom-HexBytes $change.Before
            $after=ConvertFrom-HexBytes $change.After
            if($before.Length -ne $after.Length -or (Get-HexBytes $before) -eq (Get-HexBytes $after) -or
               $offset -lt $end -or $offset -gt ([int]::MaxValue-$before.Length)) { throw 'Invalid or overlapping change' }
            $end=$offset+$before.Length
        }
    }
    return $recipe
}

$game=(Resolve-Path -LiteralPath $GameDirectory).ProviderPath
Assert-OrdinaryDirectory $game
$recipe=@(Read-Recipe (Join-Path $PSScriptRoot 'selector-patch.json'))
$backup=Join-Path $game 'Solar2-RegionalSelector-backup'
$lock=Join-Path $game '.rosetta-regional-selector.lock'

function New-Plan {
    if(Test-Path -LiteralPath $backup) { Assert-OrdinaryDirectory $backup }
    foreach($entry in $recipe) {
        $file=Join-Path $game $entry.File
        $saved=Join-Path $backup $entry.File
        $current=Read-RegularFile $file
        $currentHash=Get-BytesSHA256 $current
        if($currentHash -notin @($entry.OriginalSHA256,$entry.PatchedSHA256)) {
            throw "Unsupported or modified game assembly: $file. No assembly changes made."
        }
        $savedBytes=$null
        if(Test-Path -LiteralPath $saved) {
            $savedBytes=Read-RegularFile $saved
            Test-ExpectedHash $savedBytes $entry.OriginalSHA256 "original backup $saved"
        }
        if(($Restore -or $currentHash -eq $entry.PatchedSHA256) -and $null -eq $savedBytes) {
            throw "Missing verified original backup: $saved. Cannot safely proceed; no assembly changes made."
        }
        if($Restore) { $next=$savedBytes }
        elseif($currentHash -eq $entry.PatchedSHA256) { $next=$current }
        else {
            $next=[byte[]]$current.Clone()
            foreach($change in $entry.Changes) {
                $before=ConvertFrom-HexBytes $change.Before
                $after=ConvertFrom-HexBytes $change.After
                $offset=[int]$change.Offset
                if($offset -gt ($next.Length-$before.Length)) { throw 'Patch offset outside assembly' }
                $actual=New-Object byte[] $before.Length
                [Array]::Copy($next,$offset,$actual,0,$before.Length)
                if((Get-HexBytes $actual) -ne $change.Before) { throw 'Patch precondition failed' }
                [Array]::Copy($after,0,$next,$offset,$after.Length)
            }
            Test-ExpectedHash $next $entry.PatchedSHA256 "prepared $file"
        }
        $targetHash=if($Restore){$entry.OriginalSHA256}else{$entry.PatchedSHA256}
        [PSCustomObject]@{
            File=$file; Saved=$saved; Before=$current; BeforeHash=$currentHash
            After=$next; AfterHash=$targetHash; OriginalHash=$entry.OriginalSHA256; NeedBackup=($null -eq $savedBytes)
            Changed=($currentHash -ne $targetHash)
        }
    }
}

# Prepare and validate *both* files and backups before confirming changes.
$plan=@(New-Plan)
$changed=@($plan | Where-Object Changed)
if(!$changed.Count) {
    if($Restore) { 'Verified original assemblies are already restored.' }
    else { 'Verified selector already installed with original backups.' }
    return
}
$operation=if($Restore){'Restore original game assemblies'}else{'Install verified regional selector patch'}
if(!$PSCmdlet.ShouldProcess($game,$operation)) { return }

$handle=$null
$attempted=@()
try {
    # Prevent two copies of this script from writing concurrently. The game
    # and any updater must still be stopped before installation or restore.
    $handle=[IO.File]::Open($lock,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
    # Recheck after acquiring lock; no use of stale preflight snapshots.
    $plan=@(New-Plan)
    $changed=@($plan | Where-Object Changed)
    if(!$Restore) {
        $null=New-Item -ItemType Directory -Path $backup -Force -Confirm:$false
        Assert-OrdinaryDirectory $backup
        foreach($item in $plan) {
            if($item.NeedBackup) { Save-NewFile $item.Saved $item.Before }
            Test-ExpectedHash (Read-RegularFile $item.Saved) $item.OriginalHash $item.Saved
        }
    }
    foreach($item in $changed) {
        $attempted+=,$item
        Replace-CheckedFile $item.File $item.After $item.BeforeHash
    }
    foreach($item in $plan) { Test-ExpectedHash (Read-RegularFile $item.File) $item.AfterHash $item.File }
} catch {
    $cause=$_.Exception.Message
    $rollbackErrors=@()
    foreach($item in $attempted) {
        try {
            $now=Get-BytesSHA256 (Read-RegularFile $item.File)
            if($now -eq $item.AfterHash) { Replace-CheckedFile $item.File $item.Before $item.AfterHash }
            elseif($now -ne $item.BeforeHash) { throw "Unknown state; refusing to overwrite $($item.File)" }
        } catch { $rollbackErrors+=($_.Exception.Message) }
    }
    if($rollbackErrors.Count) {
        throw "Regional selector failed: $cause. Rollback needs manual attention: $($rollbackErrors -join '; '). Do not start the game; preserve backups."
    }
    throw "Regional selector failed: $cause. No known assembly changes remain from this attempt."
} finally {
    if($null -ne $handle) {
        $handle.Dispose()
        Remove-Item -LiteralPath $lock -Force -Confirm:$false
    }
}
if($Restore) { 'Original assemblies restored and verified.' }
else { 'Regional selector installed and verified. Keep the original assembly backups.' }

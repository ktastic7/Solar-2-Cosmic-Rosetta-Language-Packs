# Windows PowerShell 5.1+; test script behavior on synthetic files ONLY.
# Does not load or execute any game assemblies.
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$component=Split-Path -Parent $PSScriptRoot
$root=Join-Path ([IO.Path]::GetTempPath()) ('rosetta-test-'+[Guid]::NewGuid().ToString('N'))
$null=New-Item -ItemType Directory -Path $root
function Bytes([string]$s) { return ,([Text.Encoding]::ASCII.GetBytes($s)) }
function Digest([byte[]]$b) {
    $h=[Security.Cryptography.SHA256]::Create()
    try { [BitConverter]::ToString($h.ComputeHash($b)).Replace('-','') } finally { $h.Dispose() }
}
function Assert([bool]$condition,[string]$message) { if(!$condition) { throw $message } }
function Same([string]$file,[string]$expected) {
    Assert (([IO.File]::ReadAllText($file)) -ceq $expected) "Unexpected contents at $file"
}
function MustFail([scriptblock]$operation,[string]$message) {
    $threw=$false
    try { & $operation } catch { $threw=$true }
    Assert $threw $message
}
try {
    # Parse the production script first, then run a private copy alongside
    # a strictly synthetic recipe so original DLLs can never be touched.
    $tokens=$null; $errors=$null
    $null=[Management.Automation.Language.Parser]::ParseFile(
        (Join-Path $component 'Install-Regional-Selector.ps1'),[ref]$tokens,[ref]$errors)
    Assert (@($errors).Count -eq 0) 'Installer has PowerShell syntax errors'
    $fixture=Join-Path $root 'fixture'
    $game=Join-Path $root 'game'
    $null=New-Item -ItemType Directory -Path $fixture,$game
    $installer=Join-Path $fixture 'Install-Regional-Selector.ps1'
    Copy-Item -LiteralPath (Join-Path $component 'Install-Regional-Selector.ps1') -Destination $installer
    $recipePath=Join-Path $fixture 'selector-patch.json'
    $power=Join-Path $game 'Power.dll'; $core=Join-Path $game 'Solar2.Core.dll'
    $backup=Join-Path $game 'Solar2-RegionalSelector-backup'
    $lock=Join-Path $game '.rosetta-regional-selector.lock'
    $recipe=@(
        @{File='Power.dll';OriginalSHA256=(Digest (Bytes 'abcdef'));PatchedSHA256=(Digest (Bytes 'a!cdef'));Changes=@(@{Offset=1;Before='62';After='21'})}
        @{File='Solar2.Core.dll';OriginalSHA256=(Digest (Bytes 'uvwxyz'));PatchedSHA256=(Digest (Bytes 'u!wxyz'));Changes=@(@{Offset=1;Before='76';After='21'})}
    )
    ConvertTo-Json -InputObject $recipe -Depth 6 | Set-Content -Encoding ASCII -LiteralPath $recipePath
    [IO.File]::WriteAllBytes($power,(Bytes 'abcdef')); [IO.File]::WriteAllBytes($core,(Bytes 'uvwxyz'))
    & $installer -GameDirectory $game -WhatIf
    Same $power 'abcdef'; Same $core 'uvwxyz'
    Assert (!(Test-Path -LiteralPath $backup)) 'WhatIf created a backup'
    Assert (!(Test-Path -LiteralPath $lock)) 'WhatIf created a lock'
    'PASS simulation is read-only'
    [IO.File]::WriteAllBytes($core,(Bytes 'unsupported'))
    MustFail { & $installer -GameDirectory $game } 'Accepted unknown version'
    Same $power 'abcdef'
    Assert (!(Test-Path -LiteralPath $backup)) 'Unsupported preflight wrote backup'
    [IO.File]::WriteAllBytes($core,(Bytes 'uvwxyz'))
    'PASS unsupported second assembly: first untouched'
    & $installer -GameDirectory $game
    Same $power 'a!cdef'; Same $core 'u!wxyz'
    Same (Join-Path $backup 'Power.dll') 'abcdef'
    Same (Join-Path $backup 'Solar2.Core.dll') 'uvwxyz'
    & $installer -GameDirectory $game
    Same $power 'a!cdef'; Same $core 'u!wxyz'
    'PASS install, original backup and repeat install'
    & $installer -GameDirectory $game -Restore -WhatIf
    Same $power 'a!cdef'; Same $core 'u!wxyz'
    'PASS restore simulation'
    [IO.File]::WriteAllBytes((Join-Path $backup 'Power.dll'),(Bytes 'invalid'))
    MustFail { & $installer -GameDirectory $game -Restore } 'Accepted invalid backup'
    Same $power 'a!cdef'; Same $core 'u!wxyz'
    MustFail { & $installer -GameDirectory $game } 'Accepted invalid backup on repeat install'
    [IO.File]::WriteAllBytes((Join-Path $backup 'Power.dll'),(Bytes 'abcdef'))
    'PASS tampered backup refused during restore and repeat install'
    & $installer -GameDirectory $game -Restore
    Same $power 'abcdef'; Same $core 'uvwxyz'
    & $installer -GameDirectory $game -Restore
    Same $power 'abcdef'; Same $core 'uvwxyz'
    'PASS restore and repeat restore'
    # Mixed known state (a prior interrupted install, valid backups).
    [IO.File]::WriteAllBytes($power,(Bytes 'a!cdef'))
    & $installer -GameDirectory $game
    Same $power 'a!cdef'; Same $core 'u!wxyz'
    & $installer -GameDirectory $game -Restore
    'PASS mixed known state recovery'
    # Existing lock is not removed or bypassed.
    [IO.File]::WriteAllBytes($lock,(Bytes 'busy'))
    MustFail { & $installer -GameDirectory $game } 'Bypassed concurrent installer lock'
    Same $power 'abcdef'; Same $core 'uvwxyz'; Same $lock 'busy'
    Remove-Item -LiteralPath $lock
    'PASS lock respected'
    # Already patched without its backup must be refused.
    [IO.File]::WriteAllBytes($power,(Bytes 'a!cdef'))
    Remove-Item -LiteralPath (Join-Path $backup 'Power.dll')
    MustFail { & $installer -GameDirectory $game } 'Accepted patched file without backup'
    Same $power 'a!cdef'; Same $core 'uvwxyz'
    'PASS missing-backup guard'
    # Recipe path cannot escape the directory or target arbitrary files.
    $recipe[0].File='../unexpected.dll'
    ConvertTo-Json -InputObject $recipe -Depth 6 | Set-Content -Encoding ASCII -LiteralPath $recipePath
    MustFail { & $installer -GameDirectory $game } 'Accepted unapproved target'
    'PASS unexpected target guard'
    'PASS synthetic Windows installer checks'
} finally {
    Remove-Item -LiteralPath $root -Recurse -Force
}

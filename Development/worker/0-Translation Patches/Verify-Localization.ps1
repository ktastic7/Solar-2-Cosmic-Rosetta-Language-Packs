$ErrorActionPreference='Stop'
$root=Join-Path ([IO.Path]::GetTempPath()) ('Solar2BuildVerification-'+[guid]::NewGuid().ToString('N'))
$null=New-Item -ItemType Directory -Path $root
$builder=Join-Path $PSScriptRoot 'New-LocalizationPatch.ps1'
$good=Join-Path $PSScriptRoot 'Example-French-overrides.json'
& $builder -Language fr -Overrides $good -OutputDirectory $root
$patch=Join-Path $root 'Content/Languages/strung.fr.txt'
if(!(Test-Path -LiteralPath $patch)){throw 'Missing output'}
$a= & (Join-Path $PSScriptRoot 'Audit-Localization.ps1') -Candidate $patch | ConvertFrom-Json
if($a.MissingKeys.Count -or $a.ExtraKeys.Count -or $a.DuplicateKeys.Count -or $a.PlaceholderMismatches.Count){throw 'Audit failed'}
'PASS complete generated key set and placeholders'
foreach($case in @(@{Name='unknown key';Json='{"no_such_key":"x"}'},@{Name='placeholder';Json='{"missions_timepopup_under":"minutes"}'})){
 $file=Join-Path $root 'bad.json'
 [IO.File]::WriteAllText($file,$case.Json)
 $rejected=$false
 try { & $builder -Language de -Overrides $file -OutputDirectory (Join-Path $root 'bad-output') | Out-Null } catch {$rejected=$true}
 if(!$rejected){throw "Failed to reject $($case.Name)"}
 "PASS rejected $($case.Name)"
}
$rejected=$false
try { & $builder -Language fr -Overrides $good -OutputDirectory $root | Out-Null } catch {$rejected=$true}
if(!$rejected){throw 'Existing file overwritten'}
'PASS existing output protected'
# Isolate game static dictionaries between tests.
$pwsh=(Get-Process -Id $PID).Path
& $pwsh -NoProfile -File (Join-Path $PSScriptRoot 'Investigation/Test-GameLoader.ps1') -File $patch
if($LASTEXITCODE -ne 0){throw 'Generated patch loader test failed'}
& $pwsh -NoProfile -File (Join-Path $PSScriptRoot 'Investigation/Verify-GameLoader.ps1')
if($LASTEXITCODE -ne 0){throw 'Game loader verification failed'}
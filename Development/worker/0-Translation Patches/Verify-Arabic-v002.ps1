param([string]$Root=(Join-Path $PSScriptRoot '.'))
$ErrorActionPreference='Stop'
$script=Join-Path $Root 'Arabic-Script-v002'
$latin=Join-Path $Root 'Arabic-Latin-v002'
$base=@(foreach($line in [IO.File]::ReadLines((Join-Path $PSScriptRoot 'English-Baseline/strung.en.txt'))){
 $i=$line.IndexOf(':')
 if(!$line.StartsWith('//') -and $i -gt 0){$line.Substring($i+1).Trim()}
})
function Get-Rows([string]$dir){
 $rows=[Collections.Generic.Dictionary[int,string]]::new()
 foreach($file in Get-ChildItem -LiteralPath $dir -Filter 'part-*.txt'){
  foreach($line in [IO.File]::ReadLines($file.FullName)){
   $i=$line.IndexOf('|')
   if($i -lt 1){throw 'Invalid row'}
   $rows.Add([int]$line.Substring(0,$i),$line.Substring($i+1))
  }
 }
 return $rows
}
function Get-Tokens([string]$text){
 ([regex]::Matches($text,'\{[^}]+\}|<[^>]+>|\\n')|ForEach-Object Value|Sort-Object -CaseSensitive) -join '|'
}
$logical=Get-Rows $script
$roman=Get-Rows $latin
if($logical.Count -ne $base.Count -or $roman.Count -ne $base.Count){throw 'Count mismatch'}
for($i=0;$i -lt $base.Count;$i++){
 if(!$logical.ContainsKey($i) -or !$roman.ContainsKey($i)){throw "Missing $i"}
 if((Get-Tokens $logical[$i]) -cne (Get-Tokens $base[$i]) -or
    (Get-Tokens $roman[$i]) -cne (Get-Tokens $base[$i])){throw "Token mismatch $i"}
 if($roman[$i] -match '[^\x20-\x7E]'){throw "Non-ASCII Latin row $i"}
}
"PASS Arabic logical and Latin source tokens, $($base.Count) rows"
$shell=(Get-Process -Id $PID).Path
& $shell -NoProfile -File (Join-Path $PSScriptRoot 'Verify-Indexed-Localization.ps1') -SourceDirectory (Join-Path $script 'Visual-Source') -PackageDirectory (Join-Path $script 'Package-Release') -LanguageCode ar
if($LASTEXITCODE -ne 0){throw 'Arabic script loader check failed'}
& (Join-Path $PSScriptRoot 'Verify-Language-Fonts.ps1') -PatchDirectory (Join-Path $script 'Package-Release') -LanguageCode ar
& $shell -NoProfile -File (Join-Path $PSScriptRoot 'Verify-Indexed-Localization.ps1') -SourceDirectory $latin -PackageDirectory (Join-Path $latin 'Package-Release') -LanguageCode ar
if($LASTEXITCODE -ne 0){throw 'Arabic Latin loader check failed'}
& (Join-Path $PSScriptRoot 'Verify-Original-Font-Coverage.ps1') -TextFile (Join-Path $latin 'Package-Release/Content/Languages/strung.ar.txt')

param([Parameter(Mandatory)][string]$PackageDirectory,
      [Parameter(Mandatory)][string]$LanguageCode)
$ErrorActionPreference='Stop'
if(!('WordAtlasAudit' -as [type])){Add-Type -Path (Join-Path $PSScriptRoot 'Word-Atlas-Audit.cs')}
$file=Join-Path $PackageDirectory "Content/Languages/strung.$LanguageCode.txt"
$wanted=[Collections.Generic.HashSet[char]]::new()
foreach($c in [IO.File]::ReadAllText((Resolve-Path -LiteralPath $file).Path).ToCharArray()){
 $category=[Globalization.CharUnicodeInfo]::GetUnicodeCategory($c)
 if([int]$c -gt 127 -and ![char]::IsWhiteSpace($c) -and
    $category -notin @('Control','Format','NonSpacingMark','EnclosingMark','SpacingCombiningMark')){
  $null=$wanted.Add($c)
 }
}
foreach($size in 10,12,14,30){
 $original=[Collections.Generic.HashSet[int]]::new()
 foreach($n in ([IO.File]::ReadAllText((Join-Path $PSScriptRoot "Investigation/base-Venus_$size.glyphs.txt")).Split(','))){
  if($n){$null=$original.Add([int]$n)}
 }
 $added=[Collections.Generic.HashSet[char]]::new()
 foreach($c in $wanted){if(!$original.Contains([int]$c)){$null=$added.Add($c)}}
 if($added.Count){
  [WordAtlasAudit]::Check((Resolve-Path -LiteralPath (Join-Path $PackageDirectory "Content/Fonts/Venus_$size.xnb")).Path,$added)
 }
}

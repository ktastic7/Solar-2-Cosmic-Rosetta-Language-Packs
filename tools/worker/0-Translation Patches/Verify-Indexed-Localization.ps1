param([Parameter(Mandatory)][string]$SourceDirectory,
      [Parameter(Mandatory)][string]$PackageDirectory,
      [Parameter(Mandatory)][string]$LanguageCode)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Investigation/Initialize-Inspection.ps1')
$rows=[Collections.Generic.Dictionary[int,string]]::new()
foreach($file in Get-ChildItem -LiteralPath $SourceDirectory -Filter 'part-*.txt'){
 foreach($l in [IO.File]::ReadLines($file.FullName)){
  $i=$l.IndexOf('|');if($i -lt 1){throw 'Bad source row'}
  $rows.Add([int]$l.Substring(0,$i),$l.Substring($i+1))
 }
}
$base=[Collections.Generic.List[object]]::new()
foreach($l in [IO.File]::ReadLines((Join-Path $PSScriptRoot 'English-Baseline/strung.en.txt'))){
 $i=$l.IndexOf(':');if(!$l.StartsWith('//') -and $i -gt 0){$base.Add(@($l.Substring(0,$i).Trim(),$l.Substring($i+1).Trim()))}
}
$decode=@{}
$mapFile=Join-Path $PackageDirectory 'word-map.json'
if(Test-Path -LiteralPath $mapFile){
 $map=Get-Content -Raw -LiteralPath $mapFile|ConvertFrom-Json -AsHashtable
 foreach($k in $map.Keys){$decode[[int][Convert]::ToInt32($k,16)]=[string]$map[$k]}
}
$file=Join-Path $PackageDirectory "Content/Languages/strung.$LanguageCode.txt"
$strings=[Collections.Generic.Dictionary[string,string]]::new([StringComparer]::Ordinal)
foreach($l in [IO.File]::ReadLines((Resolve-Path -LiteralPath $file).Path)){
 $i=$l.IndexOf(':');if(!$l.StartsWith('//') -and $i -gt 0){$strings.Add($l.Substring(0,$i).Trim(),$l.Substring($i+1).Trim())}
}
if($rows.Count -ne $base.Count -or $strings.Count -ne $base.Count){throw 'Key count mismatch'}
function Tokens([string]$s){([regex]::Matches($s,'\{[^}]+\}|<[^>]+>')|ForEach-Object Value|Sort-Object -CaseSensitive) -join '|'}
$t=[Power.Strung]
$t::AddLanguageFile($null,(Resolve-Path -LiteralPath $file).Path)
$culture=[Globalization.CultureInfo]::GetCultureInfo($LanguageCode)
for($i=0;$i -lt $base.Count;$i++){
 $k=$base[$i][0];$english=$base[$i][1]
 if(!$rows.ContainsKey($i) -or !$strings.ContainsKey($k)){throw "Missing row $i"}
 $actual=$strings[$k]
 if((Tokens $actual) -cne (Tokens $english)){throw "Token mismatch $k"}
 $decoded=foreach($c in $actual.ToCharArray()){
  if($decode.ContainsKey([int]$c)){$decode[[int]$c]}else{[string]$c}
 }
 if(($decoded -join '') -cne $rows[$i].Trim()){throw "Decode mismatch $k"}
 if($t::Get($k,$culture) -cne $actual.Replace('\n',[string][char]10)){throw "Game loader mismatch $k"}
}
$t::TrySetLanguageFromTwoLetterName($LanguageCode)
if($t::Get('menu_back') -cne $strings['menu_back']){throw 'Language selection failed'}
"PASS $LanguageCode $($base.Count) strings, tokens, decoding, game loader and selection"

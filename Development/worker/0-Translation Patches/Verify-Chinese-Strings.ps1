$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Investigation/Initialize-Inspection.ps1')
$t=[Power.Strung]
$root=Join-Path ([IO.Path]::GetTempPath()) ('Solar2ChineseVerify-'+[guid]::NewGuid().ToString('N'))
$null=New-Item -ItemType Directory -Path $root
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'English-Baseline/strung.en.txt') -Destination (Join-Path $root 'strung.en.txt')
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'Chinese-v001/Content/Languages/strung.zh.txt') -Destination (Join-Path $root 'strung.zh.txt')
$t::AddLanguageFile($null,(Join-Path $root 'strung.en.txt'))
$t::AddLanguageFile($null,(Join-Path $root 'strung.zh.txt'))
$zh=[Globalization.CultureInfo]::GetCultureInfo('zh')
$en=[Globalization.CultureInfo]::GetCultureInfo('en')
function Read-Entries($path){
 $d=[Collections.Generic.Dictionary[string,string]]::new([StringComparer]::Ordinal)
 foreach($l in [IO.File]::ReadLines($path)){
  $i=$l.IndexOf(':');if($l.StartsWith('//') -or $i -lt 1){continue}
  $d.Add($l.Substring(0,$i).Trim(),$l.Substring($i+1).Trim().Replace('\n',"`n"))
 }
 return $d
}
$a=Read-Entries (Join-Path $root 'strung.en.txt')
$b=Read-Entries (Join-Path $root 'strung.zh.txt')
if($a.Count -ne $b.Count){throw 'Key count mismatch'}
forEach($k in $a.Keys){
 if(!$b.ContainsKey($k)){throw "Missing $k"}
 if($t::Get($k,$zh) -cne $b[$k]){throw "Game lookup differs for $k"}
 $pa=([regex]::Matches($a[$k],'(?<!\{)\{\d+(?:,[^}:]+)?(?::[^}]+)?\}(?!\})')|ForEach-Object Value|Sort-Object) -join '|'
 $pb=([regex]::Matches($b[$k],'(?<!\{)\{\d+(?:,[^}:]+)?(?::[^}]+)?\}(?!\})')|ForEach-Object Value|Sort-Object) -join '|'
 if($pa -cne $pb){throw "Format placeholder mismatch $k"}
}
$t::TrySetLanguageFromTwoLetterName('zh')
if($t::Get('menu_back') -cne '返回'){throw 'Culture selection failed'}
"PASS game loader round-tripped $($b.Count) strings"
'PASS numeric format placeholders preserved'
'PASS zh culture selection'

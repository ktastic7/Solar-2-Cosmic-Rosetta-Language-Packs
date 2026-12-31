[CmdletBinding()]
param(
 [Parameter(Mandatory)][string]$SourceDirectory,
 [Parameter(Mandatory)][ValidatePattern('^[a-z]{2}$')][string]$LanguageCode,
 [Parameter(Mandatory)][string]$OutputDirectory,
 [string]$WordPattern,
 [string]$FontFamily='Nirmala UI'
)
$ErrorActionPreference='Stop'
if(Test-Path -LiteralPath $OutputDirectory){throw 'Choose a fresh output directory'}
$keys=[Collections.Generic.List[string]]::new()
foreach($line in [IO.File]::ReadLines((Join-Path $PSScriptRoot 'English-Baseline/strung.en.txt'))){
 $i=$line.IndexOf(':')
 if(!$line.StartsWith('//') -and $i -gt 0){$keys.Add($line.Substring(0,$i).Trim())}
}
$rows=[Collections.Generic.Dictionary[int,string]]::new()
foreach($file in Get-ChildItem -LiteralPath $SourceDirectory -Filter 'part-*.txt' | Sort-Object Name){
 foreach($line in [IO.File]::ReadLines($file.FullName)){
  $i=$line.IndexOf('|');if($i -lt 1){throw "Invalid row in $($file.Name)"}
  $rows.Add([int]$line.Substring(0,$i),$line.Substring($i+1))
 }
}
if($rows.Count -ne $keys.Count){throw "Expected $($keys.Count) rows, found $($rows.Count)"}
$logical=[ordered]@{}
for($i=0;$i -lt $keys.Count;$i++){
 if(!$rows.ContainsKey($i)){throw "Missing row $i"}
 $logical[$keys[$i]]=$rows[$i]
}
$values=$logical
$wordMap=[Collections.Generic.Dictionary[string,char]]::new([StringComparer]::Ordinal)
$reverse=[Collections.Generic.Dictionary[char,string]]::new()
if($WordPattern){
 $words=[Collections.Generic.SortedSet[string]]::new([StringComparer]::Ordinal)
 foreach($v in $logical.Values){foreach($m in [regex]::Matches($v,$WordPattern)){$null=$words.Add($m.Value)}}
 $reserved=[Collections.Generic.HashSet[int]]::new()
 foreach($size in 10,12,14,30){
  foreach($n in ([IO.File]::ReadAllText((Join-Path $PSScriptRoot "Investigation/base-Venus_$size.glyphs.txt")).Split(','))){if($n){$null=$reserved.Add([int]$n)}}
 }
 $cp=0xE000
 foreach($word in $words){
  while($reserved.Contains($cp)){$cp++}
  if($cp -gt 0xF8FF){throw 'Private-use character space exhausted'}
  $wordMap.Add($word,[char]$cp);$reverse.Add([char]$cp,$word);$cp++
 }
 $values=[ordered]@{}
 foreach($k in $logical.Keys){
  $values[$k]=[regex]::Replace($logical[$k],$WordPattern,{param($m) [string]$wordMap[$m.Value]})
 }
}
$temp=Join-Path ([IO.Path]::GetTempPath()) ('Solar2Indexed-'+[guid]::NewGuid().ToString('N')+'.json')
try {
 [IO.File]::WriteAllText($temp,($values|ConvertTo-Json -Depth 5),[Text.UTF8Encoding]::new($false))
 & (Join-Path $PSScriptRoot 'New-LocalizationPatch.ps1') -Language $LanguageCode -Overrides $temp -OutputDirectory $OutputDirectory
} finally {if(Test-Path -LiteralPath $temp){Remove-Item -LiteralPath $temp}}
if($WordPattern){
 Add-Type -AssemblyName System.Drawing.Common
 $d=Split-Path ([System.Drawing.Font].Assembly.Location)
 $refs=@(Get-ChildItem "$PSHOME/ref/*.dll" | Select-Object -ExpandProperty FullName)+@(
  (Join-Path $d 'System.Drawing.Common.dll'),(Join-Path $d 'System.Private.Windows.Core.dll'),(Join-Path $d 'System.Private.Windows.GdiPlus.dll'))
 if(!('SolarWordFontExtension' -as [type])){Add-Type -Path (Join-Path $PSScriptRoot 'Word-SpriteFont.cs') -ReferencedAssemblies $refs}
 $fontDir=Join-Path $OutputDirectory 'Content/Fonts'
 $null=New-Item -ItemType Directory -Path $fontDir
 Add-Type -AssemblyName System.IO.Compression.FileSystem
 $zip=[IO.Compression.ZipFile]::OpenRead((Resolve-Path (Join-Path $PSScriptRoot '../Solar 2.zip')).Path)
 try {
  foreach($size in 10,12,14,30){
   $s=$zip.GetEntry("Solar 2/Content/Fonts/Venus_$size.xnb").Open();$mem=[IO.MemoryStream]::new()
   try {
    $s.CopyTo($mem);$mem.Position=0
    [SolarWordFontExtension]::Build($mem,(Join-Path (Resolve-Path $fontDir).Path "Venus_$size.xnb"),$reverse,$FontFamily)
    "Built word atlas $size with $($reverse.Count) words"
   } finally {$s.Dispose();$mem.Dispose()}
  }
 } finally {$zip.Dispose()}
 $manifest=[ordered]@{}
 foreach($c in $reverse.Keys){$manifest[('{0:X4}' -f [int]$c)]=$reverse[$c]}
 [IO.File]::WriteAllText((Join-Path $OutputDirectory 'word-map.json'),($manifest|ConvertTo-Json),[Text.UTF8Encoding]::new($false))
}
Write-Host "Built $($keys.Count) strings for $LanguageCode"

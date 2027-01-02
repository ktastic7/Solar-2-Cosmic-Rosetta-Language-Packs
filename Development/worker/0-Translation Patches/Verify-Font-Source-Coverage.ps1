param([Parameter(Mandatory)][string]$TextFile,
      [Parameter(Mandatory)][string]$FontFamily)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName PresentationCore
$family=[Windows.Media.FontFamily]::new($FontFamily)
$typeface=$family.GetTypefaces() | Select-Object -First 1
$glyphs=$null
if(!$typeface -or !$typeface.TryGetGlyphTypeface([ref]$glyphs)){throw "Cannot inspect $FontFamily"}
$original=[Collections.Generic.HashSet[int]]::new()
foreach($n in ([IO.File]::ReadAllText((Join-Path $PSScriptRoot 'Investigation/base-Venus_10.glyphs.txt')).Split(','))){
 if($n){$null=$original.Add([int]$n)}
}
$needed=[Collections.Generic.HashSet[int]]::new()
foreach($c in [IO.File]::ReadAllText((Resolve-Path -LiteralPath $TextFile).Path).ToCharArray()){
 if([int]$c -gt 127 -and ![char]::IsWhiteSpace($c) -and ![char]::IsControl($c) -and !$original.Contains([int]$c)){
  $null=$needed.Add([int]$c)
 }
}
$missing=@($needed | Where-Object {!$glyphs.CharacterToGlyphMap.ContainsKey($_)})
if($missing.Count){throw "$FontFamily lacks $((@($missing | ForEach-Object {'U+{0:X4}' -f $_})) -join ', ')"}
"PASS $FontFamily source coverage for $($needed.Count) added characters"

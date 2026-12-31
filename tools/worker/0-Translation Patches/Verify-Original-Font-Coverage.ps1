param([Parameter(Mandatory)][string]$TextFile)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
if(!('WordAtlasAudit' -as [type])){Add-Type -Path (Join-Path $PSScriptRoot 'Word-Atlas-Audit.cs')}
$chars=[Collections.Generic.HashSet[char]]::new()
foreach($c in ([IO.File]::ReadAllText((Resolve-Path -LiteralPath $TextFile).Path)).ToCharArray()){
 if([int]$c -gt 127 -and ![char]::IsWhiteSpace($c) -and ![char]::IsControl($c)){$null=$chars.Add($c)}
}
$temp=Join-Path ([IO.Path]::GetTempPath()) ('Solar2FontAudit-'+[guid]::NewGuid().ToString('N'))
$null=New-Item -ItemType Directory -Path $temp
$zip=[IO.Compression.ZipFile]::OpenRead((Resolve-Path (Join-Path $PSScriptRoot '../Solar 2.zip')).Path)
try {
 foreach($size in 10,12,14,30){
  $known=[Collections.Generic.HashSet[int]]::new()
  foreach($n in ([IO.File]::ReadAllText((Join-Path $PSScriptRoot "Investigation/base-Venus_$size.glyphs.txt")).Split(','))){if($n){$null=$known.Add([int]$n)}}
  $missing=@($chars|Where-Object {!$known.Contains([int]$_)})
  if($missing.Count){throw "Venus_$size missing $($missing -join '')"}
  $file=Join-Path $temp "Venus_$size.xnb"
  [IO.Compression.ZipFileExtensions]::ExtractToFile($zip.GetEntry("Solar 2/Content/Fonts/Venus_$size.xnb"),$file,$false)
  [WordAtlasAudit]::Check($file,$chars)
 }
} finally {$zip.Dispose()}

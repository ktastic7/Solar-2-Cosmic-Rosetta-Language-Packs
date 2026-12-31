[CmdletBinding()]
param([string]$PatchDirectory=(Join-Path $PSScriptRoot 'Chinese-v001'),
      [string]$Archive=(Join-Path $PSScriptRoot '../Solar 2.zip'),
      [string]$FontFamily='Arial',[string]$LanguageCode='ar')
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing.Common
Add-Type -AssemblyName System.IO.Compression.FileSystem
$d=Split-Path ([System.Drawing.Font].Assembly.Location)
$refs=@(Get-ChildItem "$PSHOME/ref/*.dll" | Select-Object -ExpandProperty FullName)+@(
 (Join-Path $d 'System.Drawing.Common.dll'),
 (Join-Path $d 'System.Private.Windows.Core.dll'),
 (Join-Path $d 'System.Private.Windows.GdiPlus.dll'))
if(!('SolarFontExtension' -as [type])){Add-Type -Path (Join-Path $PSScriptRoot 'Extend-SpriteFont.cs') -ReferencedAssemblies $refs}
$installed=[System.Drawing.Text.InstalledFontCollection]::new()
try {if($FontFamily -notin $installed.Families.Name){throw "Font not installed: $FontFamily"}} finally {$installed.Dispose()}
$text=[IO.File]::ReadAllText((Resolve-Path -LiteralPath (Join-Path $PatchDirectory ("Content/Languages/strung."+$LanguageCode+".txt"))).Path)
$fontDir=Join-Path $PatchDirectory 'Content/Fonts'
$null=New-Item -ItemType Directory -Path $fontDir -Force
foreach($size in 10,12,14,30){if(Test-Path -LiteralPath (Join-Path $fontDir "Venus_$size.xnb")){throw "Font output exists: Venus_$size.xnb"}}
$zip=[IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $Archive).Path)
try {
 foreach($size in 10,12,14,30){
  $entry=$zip.GetEntry("Solar 2/Content/Fonts/Venus_$size.xnb")
  if(!$entry){throw "Missing source font $size"}
  $s=$entry.Open();$m=[IO.MemoryStream]::new()
  try {
   $s.CopyTo($m);$m.Position=0
   $out=Join-Path (Resolve-Path -LiteralPath $fontDir).Path "Venus_$size.xnb"
   [SolarFontExtension]::Build($m,$out,$text,$FontFamily)
   "Built Venus_$size.xnb ($((Get-Item -LiteralPath $out).Length) bytes)"
  } finally {$s.Dispose();$m.Dispose()}
 }
} finally {$zip.Dispose()}

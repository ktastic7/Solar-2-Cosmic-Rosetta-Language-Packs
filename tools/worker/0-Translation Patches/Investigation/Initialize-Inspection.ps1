$ErrorActionPreference='Stop'
if(!$global:Solar2InspectionDirectory) {
 Add-Type -AssemblyName System.IO.Compression.FileSystem
 $archive=Join-Path $PSScriptRoot '../../Solar 2.zip'
 $dir=Join-Path ([IO.Path]::GetTempPath()) ('Solar2LocalizationInspection-'+[guid]::NewGuid().ToString('N'))
 $null=New-Item -ItemType Directory -Path $dir
 $z=[IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $archive).Path)
 try {
  foreach($name in 'MonoGame.Framework','SpriteSheetRuntime','PowerRuntime','Power','BinaryFormatDataStructure','Solar2.Core','Solar2') {
   $entry=$z.GetEntry("Solar 2/$name.dll")
   if(!$entry){throw "Missing assembly $name"}
   [IO.Compression.ZipFileExtensions]::ExtractToFile($entry,(Join-Path $dir "$name.dll"),$false)
  }
 } finally {$z.Dispose()}
 foreach($name in 'MonoGame.Framework','SpriteSheetRuntime','PowerRuntime','Power','BinaryFormatDataStructure','Solar2.Core','Solar2') {
  $null=[Reflection.Assembly]::LoadFrom((Join-Path $dir "$name.dll"))
 }
 $global:Solar2InspectionDirectory=$dir
}
$dir=$global:Solar2InspectionDirectory

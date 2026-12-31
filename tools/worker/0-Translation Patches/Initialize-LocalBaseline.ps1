[CmdletBinding()]
param([string]$Archive=(Join-Path $PSScriptRoot '../Solar 2.zip'))
$ErrorActionPreference='Stop'
if(!$IsWindows){throw 'The offline font worker requires Windows PowerShell 7.5 or newer.'}
if($PSVersionTable.PSVersion -lt [version]'7.5'){throw 'PowerShell 7.5 or newer required.'}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip=[IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $Archive).Path)
try {
 $entries=@($zip.Entries | Where-Object FullName -ceq 'Solar 2/Content/Languages/strung.en.txt')
 if($entries.Count -ne 1 -or $entries[0].Length -gt 1MB){throw 'Expected one English baseline file in the trusted archive.'}
 $stream=$entries[0].Open()
 $mem=[IO.MemoryStream]::new()
 try {
  $stream.CopyTo($mem)
  $bytes=$mem.ToArray()
  $hash=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($bytes))
  if($hash -ne '350A09FF5EF7D98C160983CBDAAA0C5DA9F711F3B3A725C9D86FD5E302185B5C'){throw 'Baseline hash mismatch: the archive is not the supported game baseline.'}
 } finally {$stream.Dispose();$mem.Dispose()}
} finally {$zip.Dispose()}
foreach($target in 'English-Baseline/strung.en.txt','Investigation/strung.en.reference.txt'){
 $path=Join-Path $PSScriptRoot $target
 if(Test-Path -LiteralPath $path){
  if((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $hash){throw "Existing local baseline differs: $path"}
 } else {
  $null=New-Item -ItemType Directory -Path (Split-Path $path) -Force
  [IO.File]::WriteAllBytes($path,$bytes)
 }
}
'PASS local English baseline hash'

param([Parameter(Mandatory)][string]$SourceDirectory,
      [Parameter(Mandatory)][string]$VisualDirectory)
$ErrorActionPreference='Stop'
if(Test-Path -LiteralPath $VisualDirectory){throw 'Choose a fresh visual directory'}
Add-Type -Path (Join-Path $PSScriptRoot 'Arabic-v001/Arabic-Transform.cs')
$null=New-Item -ItemType Directory -Path $VisualDirectory
foreach($file in Get-ChildItem -LiteralPath $SourceDirectory -Filter 'part-*.txt'){
 $out=foreach($line in [IO.File]::ReadLines($file.FullName)){
  $i=$line.IndexOf('|');if($i -lt 1){throw 'Invalid row'}
  $value=$line.Substring($i+1)
  $visual=foreach($part in [regex]::Split($value,'\\n')){
   if($part -match '[\u0621-\u063A\u0641-\u064A]'){[ArabicTransform]::VisualLine($part)}else{$part}
  }
  $line.Substring(0,$i+1)+($visual -join '\n')
 }
 [IO.File]::WriteAllLines((Join-Path (Resolve-Path $VisualDirectory).Path $file.Name),[string[]]$out,[Text.UTF8Encoding]::new($false))
}

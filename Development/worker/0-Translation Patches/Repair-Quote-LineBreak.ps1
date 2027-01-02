param([Parameter(Mandatory)][string]$SourceDirectory)
$ErrorActionPreference='Stop'
$file=Join-Path $SourceDirectory 'part-0.txt'
$line=[IO.File]::ReadAllLines((Resolve-Path -LiteralPath $file).Path) | Where-Object {$_.StartsWith('23|')} | Select-Object -First 1
if(!$line){throw 'Missing quote row'}
$count=[regex]::Matches($line,'\\n').Count
if($count -eq 2){return}
if($count -ne 1){throw 'Unexpected quote line breaks'}
$edit=Join-Path $SourceDirectory 'quote-linebreak-fix.txt'
[IO.File]::WriteAllText((Join-Path (Resolve-Path $SourceDirectory).Path 'quote-linebreak-fix.txt'),$line.Replace('\n','\n \n'),[Text.UTF8Encoding]::new($false))
& (Join-Path $PSScriptRoot 'Apply-Indexed-Edits.ps1') -SourceDirectory $SourceDirectory -EditsFile $edit

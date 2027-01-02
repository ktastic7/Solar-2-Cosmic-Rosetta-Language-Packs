param([Parameter(Mandatory)][string]$SourceDirectory,
      [Parameter(Mandatory)][ValidateSet(1,2)][int]$Pass)
$ErrorActionPreference='Stop'
$out=Join-Path $SourceDirectory "applied-pass-$Pass.txt"
if(Test-Path -LiteralPath $out){throw 'Pass already applied'}
$raw=@(foreach($part in 'first','middle','last'){
 [IO.File]::ReadAllLines((Resolve-Path -LiteralPath (Join-Path $SourceDirectory "review-$Pass-$part.txt")).Path)
})
$unique=[Collections.Generic.Dictionary[int,string]]::new()
foreach($line in $raw){
 $i=$line.IndexOf('|')
 if($i -lt 1){throw 'Invalid review row'}
 $index=[int]$line.Substring(0,$i)
 if($unique.ContainsKey($index)){
  if($unique[$index] -cne $line){throw "Conflicting review rows at $index"}
 }else{$unique.Add($index,$line)}
}
$rows=@($unique.Values)
if($Pass -eq 1){
 $draft=Join-Path $SourceDirectory 'Draft'
 $null=New-Item -ItemType Directory -Path $draft
 Copy-Item -Path (Join-Path $SourceDirectory 'part-*.txt') -Destination $draft
}
[IO.File]::WriteAllLines((Join-Path (Resolve-Path $SourceDirectory).Path "applied-pass-$Pass.txt"),[string[]]$rows,[Text.UTF8Encoding]::new($false))
if($rows.Count){& (Join-Path $PSScriptRoot 'Apply-Indexed-Edits.ps1') -SourceDirectory $SourceDirectory -EditsFile $out}

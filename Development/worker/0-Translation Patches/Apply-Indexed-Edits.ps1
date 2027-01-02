param([Parameter(Mandatory)][string]$SourceDirectory,
      [Parameter(Mandatory)][string]$EditsFile)
$ErrorActionPreference='Stop'
$edits=[Collections.Generic.Dictionary[int,string]]::new()
foreach($line in [IO.File]::ReadLines((Resolve-Path -LiteralPath $EditsFile).Path)){
 $i=$line.IndexOf('|');if($i -lt 1){throw 'Invalid edit row'}
 $edits.Add([int]$line.Substring(0,$i),$line.Substring($i+1))
}
$used=[Collections.Generic.HashSet[int]]::new()
foreach($file in Get-ChildItem -LiteralPath $SourceDirectory -Filter 'part-*.txt'){
 $rows=foreach($line in [IO.File]::ReadLines($file.FullName)){
  $i=$line.IndexOf('|');if($i -lt 1){throw 'Invalid source row'}
  $index=[int]$line.Substring(0,$i)
  if($edits.ContainsKey($index)){$null=$used.Add($index);"$index|$($edits[$index])"}else{$line}
 }
 [IO.File]::WriteAllLines($file.FullName,[string[]]$rows,[Text.UTF8Encoding]::new($false))
}
if($used.Count -ne $edits.Count){throw 'Some edits were not applied'}
"Applied $($used.Count) reviewed edits"

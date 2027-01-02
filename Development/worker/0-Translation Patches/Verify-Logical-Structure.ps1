param([Parameter(Mandatory)][string]$SourceDirectory)
$ErrorActionPreference='Stop'
$base=@(foreach($line in [IO.File]::ReadLines((Join-Path $PSScriptRoot 'English-Baseline/strung.en.txt'))){
 $i=$line.IndexOf(':')
 if(!$line.StartsWith('//') -and $i -gt 0){$line.Substring($i+1).Trim()}
})
$rows=[Collections.Generic.Dictionary[int,string]]::new()
foreach($file in Get-ChildItem -LiteralPath $SourceDirectory -Filter 'part-*.txt'){
 foreach($line in [IO.File]::ReadLines($file.FullName)){
  $i=$line.IndexOf('|')
  if($i -lt 1){throw 'Invalid row'}
  $rows.Add([int]$line.Substring(0,$i),$line.Substring($i+1))
 }
}
function Get-Structure([string]$s){
 ([regex]::Matches($s,'\{[^}]+\}|<[^>]+>|\\n')|ForEach-Object Value|Sort-Object -CaseSensitive) -join '|'
}
if($rows.Count -ne $base.Count){throw 'Count mismatch'}
for($i=0;$i -lt $base.Count;$i++){
 if(!$rows.ContainsKey($i) -or (Get-Structure $rows[$i]) -cne (Get-Structure $base[$i])){throw "Structure mismatch at $i"}
}
"PASS $($base.Count) source indices, placeholders, tags and line breaks"

param([Parameter(Mandatory)][string]$Draft,
      [Parameter(Mandatory)][string]$Destination,
      [string]$Review1,
      [string]$Review2,
      [string]$Review3)
$ErrorActionPreference='Stop'
if(Test-Path -LiteralPath $Destination){throw 'Use a fresh source directory'}
$data=Get-Content -Raw -LiteralPath $Draft | ConvertFrom-Json -AsHashtable
$base=@(Get-Content (Join-Path $PSScriptRoot '../0-Translation Patches/English-Baseline/strung.en.txt') |
 Where-Object {$_ -notmatch '^//' -and $_.IndexOf(':') -gt 0} |
 ForEach-Object {$_.Substring($_.IndexOf(':')+1).Trim()})
if($data.Count -ne $base.Count){throw 'Incomplete draft'}
$rows=@{}
for($i=0;$i -lt $base.Count;$i++){
 if(!$data.ContainsKey("$i")){throw "Missing $i"}
 $v=[string]$data["$i"]
 if($v -match '[\r\n]'){throw "Unexpected newline $i"}
 # Short interface labels should retain the source punctuation.
 if($base[$i].Length -lt 55 -and $base[$i] -notmatch '\\n|[.!?]$'){
  if($base[$i] -match ':$'){$v=$v.TrimEnd(' ','.','!','?',':')+':'}
  elseif($base[$i] -notmatch '[-]$'){$v=$v.TrimEnd(' ','.','!','?',':')}
 }
 $rows[$i]=$v
}
foreach($review in $Review1,$Review2,$Review3){
 if(!$review){continue}
 foreach($line in [IO.File]::ReadLines((Resolve-Path -LiteralPath $review).Path)){
  $p=$line.IndexOf('|')
  if($p -lt 1){continue}
  $index=[int]$line.Substring(0,$p)
  if(!$rows.ContainsKey($index)){throw "Unknown index $index"}
  $rows[$index]=$line.Substring($p+1)
 }
}
$null=New-Item -ItemType Directory -Path $Destination
for($part=0;$part -lt 3;$part++){
 $start=@(0,190,380)[$part]
 $end=@(189,379,568)[$part]
 $lines=foreach($i in $start..$end){"$i|$($rows[$i])"}
 [IO.File]::WriteAllLines((Join-Path (Resolve-Path $Destination).Path "part-$part.txt"),[string[]]$lines,[Text.UTF8Encoding]::new($false))
}
& (Join-Path $PSScriptRoot '../0-Translation Patches/Verify-Logical-Structure.ps1') -SourceDirectory $Destination

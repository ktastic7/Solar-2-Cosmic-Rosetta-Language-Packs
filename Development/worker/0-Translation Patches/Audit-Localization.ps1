param(
 [string]$Reference=(Join-Path $PSScriptRoot 'Investigation/strung.en.reference.txt'),
 [string]$Candidate=(Join-Path $PSScriptRoot 'Investigation/example.strung.en.txt'),
 [string]$Glyphs=(Join-Path $PSScriptRoot 'Investigation/base-Venus_12.glyphs.txt')
)
$ErrorActionPreference='Stop'
function Read-Strings($path) {
 $d=[Collections.Generic.Dictionary[string,string]]::new([StringComparer]::Ordinal)
 $dup=[Collections.Generic.List[string]]::new()
 $bad=0
 foreach($line in [IO.File]::ReadLines((Resolve-Path -LiteralPath $path).Path)){
  if($line.StartsWith('//') -or [string]::IsNullOrWhiteSpace($line)){continue}
  $i=$line.IndexOf(':')
  if($i -lt 1){$bad++;continue}
  $key=$line.Substring(0,$i).Trim();$value=$line.Substring($i+1).Trim()
  if($d.ContainsKey($key)){$dup.Add($key)}else{$d.Add($key,$value)}
 }
 return @{Data=$d;Duplicates=$dup;Malformed=$bad}
}
function Tokens($s){ @([regex]::Matches($s,'(?<!\{)\{\d+(?:,[^}:]+)?(?::[^}]+)?\}(?!\})') | ForEach-Object {$_.Value} | Sort-Object -CaseSensitive) -join '|' }
$a=Read-Strings $Reference;$b=Read-Strings $Candidate
$missing=@($a.Data.Keys | Where-Object {!$b.Data.ContainsKey($_)} | Sort-Object)
$extra=@($b.Data.Keys | Where-Object {!$a.Data.ContainsKey($_)} | Sort-Object)
$tokenErrors=@($a.Data.Keys | Where-Object {$b.Data.ContainsKey($_) -and (Tokens $a.Data[$_]) -cne (Tokens $b.Data[$_])} | Sort-Object)
$set=[Collections.Generic.HashSet[int]]::new()
foreach($v in ([IO.File]::ReadAllText((Resolve-Path -LiteralPath $Glyphs).Path).Split(','))){if($v){$null=$set.Add([int]$v)}}
$uncovered=[Collections.Generic.HashSet[int]]::new()
foreach($v in $b.Data.Values){foreach($ch in $v.ToCharArray()){if(![char]::IsControl($ch) -and !$set.Contains([int]$ch)){$null=$uncovered.Add([int]$ch)}}}
[ordered]@{
 ReferenceKeys=$a.Data.Count; CandidateKeys=$b.Data.Count
 DuplicateKeys=@($b.Duplicates); MalformedLines=$b.Malformed
 MissingKeys=$missing; ExtraKeys=$extra; PlaceholderMismatches=$tokenErrors
 MissingGlyphCount=$uncovered.Count
 MissingGlyphExamples=@($uncovered | Sort-Object | Select-Object -First 40 | ForEach-Object {'U+{0:X4} {1}' -f $_,[char]$_})
} | ConvertTo-Json -Depth 5

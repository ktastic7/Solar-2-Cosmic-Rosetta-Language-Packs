[CmdletBinding()]
param(
 [Parameter(Mandatory)][ValidatePattern('^[a-z]{2}$')][string]$Language,
 [Parameter(Mandatory)][string]$Overrides,
 [Parameter(Mandatory)][string]$OutputDirectory,
 [string]$Reference=(Join-Path $PSScriptRoot 'Investigation/strung.en.reference.txt')
)
$ErrorActionPreference='Stop'
if($Language -eq 'en'){throw 'Use a new two-letter language code.'}
$utf8=[Text.UTF8Encoding]::new($false)
$source=[IO.File]::ReadAllText((Resolve-Path -LiteralPath $Reference).Path)
$map=Get-Content -Raw -LiteralPath $Overrides | ConvertFrom-Json -AsHashtable -DateKind String
if($map -isnot [System.Collections.IDictionary]){throw 'Overrides must be a JSON object.'}
$known=[Collections.Generic.Dictionary[string,string]]::new([StringComparer]::Ordinal)
$lines=[regex]::Split($source,'\r?\n')
foreach($line in $lines){
 if($line.StartsWith('//')){continue}
 $pos=$line.IndexOf(':')
 if($pos -lt 0){continue}
 $key=$line.Substring(0,$pos).Trim()
 if(!$key){throw 'Empty key in reference.'}
 $known.Add($key,$line.Substring($pos+1).Trim())
}
function Get-Placeholders([string]$value){
 @([regex]::Matches($value,'(?<!\{)\{\d+(?:,[^}:]+)?(?::[^}]+)?\}(?!\})') | ForEach-Object {$_.Value} | Sort-Object -CaseSensitive) -join '|'
}
foreach($key in $map.Keys){
 if(!$known.ContainsKey($key)){throw "Unknown key: $key"}
 if($map[$key] -isnot [string]){throw "Value must be a string: $key"}
 $value=[string]$map[$key]
 if($value.Contains("`n") -or $value.Contains("`r")){throw "Use literal backslash-n for line breaks: $key"}
 if((Get-Placeholders $value) -cne (Get-Placeholders $known[$key])){throw "Placeholder mismatch: $key"}
}
for($i=0;$i -lt $lines.Length;$i++){
 $line=$lines[$i]
 if($line.StartsWith('//')){continue}
 $pos=$line.IndexOf(':')
 if($pos -lt 0){continue}
 $key=$line.Substring(0,$pos).Trim()
 # JSON is read as an ordered dictionary. Match keys with ordinal case sensitivity.
 foreach($candidate in $map.Keys){
  if([string]::Equals($key,$candidate,[StringComparison]::Ordinal)){
   $lines[$i]=$line.Substring(0,$pos+1)+"`t"+$map[$candidate]
   break
  }
 }
}
$dest=Join-Path $OutputDirectory "Content/Languages"
$null=New-Item -ItemType Directory -Path $dest -Force
$file=Join-Path $dest "strung.$Language.txt"
if(Test-Path -LiteralPath $file){throw "Output already exists: $file"}
[IO.File]::WriteAllText($file,($lines -join "`r`n"),$utf8)
"Created $file with $($map.Count) overrides and $($known.Count) total keys."

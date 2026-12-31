param([Parameter(Mandatory)][string]$File)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Initialize-Inspection.ps1')
$t=[Power.Strung]
try {
 $t::AddLanguageFile($null,(Resolve-Path -LiteralPath $File).Path)
 $cultures=$t::GetAllCultures()
 $culture=$cultures | Where-Object {$_.Name -ne 'en'} | Select-Object -First 1
 if(!$culture){$culture=$cultures | Select-Object -First 1}
 $dict=$t::GetAll()
 "Loaded culture=$($culture.Name) currentKeys=$($dict.Count)"
 foreach($key in 'splash_pc','menu_back','missing_test_key') {
  try {"$key => $($t::Get($key,$culture))"} catch {"$key ERROR $($_.Exception.Message)"}
 }
} catch {
 "LOAD ERROR: $($_.Exception.ToString())"
 exit 1
}

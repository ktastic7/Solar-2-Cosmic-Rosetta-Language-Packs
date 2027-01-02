param([Parameter(Mandatory)][string]$GameDirectory,
      [Parameter(Mandatory)][string]$SpainFile,
      [Parameter(Mandatory)][string]$NeutralFile)
$ErrorActionPreference='Stop'
$game=(Resolve-Path $GameDirectory).Path
foreach($name in 'MonoGame.Framework','SpriteSheetRuntime','PowerRuntime','Power','BinaryFormatDataStructure','Solar2.Core','Solar2'){
 $a=[Reflection.Assembly]::LoadFrom((Join-Path $game "$name.dll"))
 if($name -eq 'Power'){$power=$a}
}
$t=$power.GetType('Power.Strung')
$t::AddLanguageFile($null,(Resolve-Path $NeutralFile).Path)
$t::AddLanguageFile($null,(Resolve-Path $SpainFile).Path)
$values=@{}
foreach($locale in 'es','es-ES','es'){
 $t::TrySetLanguageFromTwoLetterName($locale)
 if($t::Culture.Name -ne $locale){throw "Selection failed $locale"}
 $values[$locale]=$t::Get('splash_pc')
 "PASS selection $locale"
}
if($values['es'] -ceq $values['es-ES']){throw 'Expected distinct regional text'}
$t::TrySetLanguageFromTwoLetterName('es-ES')
foreach($line in [IO.File]::ReadLines((Resolve-Path $SpainFile).Path)){
 $i=$line.IndexOf(':')
 if(!$line.StartsWith('//') -and $i -gt 0){
  $key=$line.Substring(0,$i).Trim()
  $value=$line.Substring($i+1).Trim().Replace('\n',[string][char]10)
  if($t::Get($key) -cne $value){throw "String mismatch $key"}
 }
}
'PASS es-ES game loader'

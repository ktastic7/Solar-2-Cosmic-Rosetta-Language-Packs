$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot
$source=Join-Path $root 'Spanish-Mexico-v001'
$rules=@(
 @('Presiona','Pulsa'),@('presiona','pulsa'),@('Presionar','Pulsar'),@('presionar','pulsar'),
 @('pantalla de título','pantalla del título'),@('pantalla completa','pantalla completa'),
 @('lanzar hacia afuera','lanzar hacia fuera'),@('hacia afuera','hacia fuera'),
 @('pastel de manzana','tarta de manzana'),@('desde cero','desde el principio'),
 @('controles','controles'),@('qué tan grande','cuán grande'),
 @('salieron las encuestas','ya están aquí las encuestas'),@('ya salieron','ya están aquí'),
 @('clic izquierdo','clic izquierdo'),@('deberías pausar','deberías poner el juego en pausa'),
 @('pausar el juego','poner el juego en pausa'),@('para pausar','para poner en pausa'),
 @('se limpian fácil','se limpian fácilmente'),@('más genialidad','más espectacularidad'),
 @('genialidad','espectacularidad'),@('increíble','increíble'),@('de arriba','de arriba')
)
foreach($file in Get-ChildItem -LiteralPath $source -Filter 'part-*.txt'){
 $lines=foreach($line in [IO.File]::ReadLines($file.FullName)){
  $i=$line.IndexOf('|')
  if($i -lt 1){throw 'Invalid source'}
  $value=$line.Substring($i+1)
  foreach($rule in $rules){$value=$value.Replace($rule[0],$rule[1])}
  $line.Substring(0,$i+1)+$value
 }
 [IO.File]::WriteAllLines((Join-Path $PSScriptRoot $file.Name),[string[]]$lines,[Text.UTF8Encoding]::new($false))
}

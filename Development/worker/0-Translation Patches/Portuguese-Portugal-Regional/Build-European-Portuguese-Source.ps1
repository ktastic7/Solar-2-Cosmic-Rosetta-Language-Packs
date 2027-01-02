param([Parameter(Mandatory)][string]$BrazilSource,
      [Parameter(Mandatory)][string]$OutputDirectory)
$ErrorActionPreference='Stop'
if(Test-Path -LiteralPath $OutputDirectory){throw 'Choose a fresh output directory'}
$null=New-Item -ItemType Directory -Path $OutputDirectory
$pairs=@(
 @('espaços de salvamento','espaços de gravação'),@('versão de demonstração','versão de demonstração'),
 @('botão esquerdo do mouse','botão esquerdo do rato'),@('botão direito do mouse','botão direito do rato'),
 @('Left Mouse Click','Left Mouse Click'),@('Right Mouse Click','Right Mouse Click'),
 @('tela de título','ecrã de título'),@('tela cheia','ecrã inteiro'),
 @('tem certeza de que','tem a certeza de que'),@('tem certeza','tem a certeza'),
 @('tem certeza de','tem a certeza de'),@('em um','num'),@('em uma','numa'),
 @('em que','em que'),@('em um planeta','num planeta'),@('em uma missão','numa missão'),
 @('se você','se'),@('que você','que'),@('quando você','quando'),
 @('para você','para si'),@('de você','de si'),@('com você','consigo'),@('a você','a si'),
 @('em você','contra si'),@('por você','por si'),@('você',''),
 @('pressione','prima'),@('pressionar','premir'),@('pressionando','premindo'),
 @('tela','ecrã'),@('telas','ecrãs'),@('controle','comando'),@('controles','controlos'),
 @('configurações','definições'),@('configuração','definição'),@('configurar','configurar'),
 @('salvamento','gravação'),@('salvamentos','gravações'),@('salvar','guardar'),
 @('salvando','a guardar'),@('salvo','guardado'),@('salvos','guardados'),
 @('salva','guardada'),@('salvas','guardadas'),@('salvou','guardou'),
 @('nêutrons','neutrões'),@('nêutron','neutrão'),@('nômades','nómadas'),@('nômade','nómada'),
 @('Nômade','Nómada'),@('trapaças','batota'),@('trapaça','batota'),
 @('prêmios','prémios'),@('prêmio','prémio'),@('torretas','torres de defesa'),@('torreta','torre de defesa'),
 @('abortar','abandonar'),@('abortada','abandonada'),@('abortado','abandonado'),
 @('aborte','abandone'),@('abortam','abandonam'),@('desempenho','desempenho'),
 @('travará','bloqueará'),@('travar','bloquear'),@('travou','bloqueou'),
 @('geração','criação'),@('gerar','criar'),@('geração instantânea','criação instantânea'),
 @('exibição','apresentação'),@('redefinir','repor'),@('restaurar padrão','repor predefinição'),
 @('valores padrão','valores predefinidos'),@('valor padrão','valor predefinido'),
 @('escaneamento','digitalização'),@('escanear','digitalizar'),@('equipe','equipa'),
 @('equipes','equipas'),@('usuário','utilizador'),@('usuários','utilizadores'),
 @('legal','fixe'),@('descolada','porreira'),@('descolado','porreiro'),
 @('bonito demais','demasiado bonito'),@('fácil demais','demasiado fácil'),
 @('fácil','fácil'),@('demais','demais'),@('perigoso','perigoso'),
 @('asteroides','asteroides'),@('10 quadrilhões','10 mil biliões'),
 @('trilhões','biliões'),@('bilhões','mil milhões'),@('milhões','milhões'),
 @('gravidade','gravidade'),@('deixa comigo','deixe comigo'),
 @('se saiu bem','saiu-se bem'),@('se rende','se rende')
)
foreach($part in 0..2){
 $rows=foreach($line in [IO.File]::ReadAllLines((Resolve-Path (Join-Path $BrazilSource "part-$part.txt")).Path)){
  $i=$line.IndexOf('|');if($i -lt 1){throw 'Invalid row'}
  $prefix=$line.Substring(0,$i+1);$value=$line.Substring($i+1)
  foreach($pair in $pairs){
   $pattern='(?:(?<![\p{L}\p{M}])|(?<=\\n))'+[regex]::Escape($pair[0])+'(?![\p{L}\p{M}])'
   $replacement=$pair[1]
   $value=[regex]::Replace($value,$pattern,{
    param($m)
    if($m.Value -cmatch '^[A-ZÁÉÍÓÚÂÊÔÃÕÇ]'){
     if($replacement.Length){return $replacement.Substring(0,1).ToUpperInvariant()+$replacement.Substring(1)}
    }
    return $replacement
   },[Text.RegularExpressions.RegexOptions]::IgnoreCase)
  }
  $value=[regex]::Replace($value,'(^|(?<=[.!?])\s+|(?<=\\n))\s*([a-záéíóúâêôãõç])',{
   param($m) $m.Value.Substring(0,$m.Value.Length-1)+$m.Groups[2].Value.ToUpperInvariant()
  })
  $value=[regex]::Replace($value,' {2,}',' ')
  $prefix+$value.Trim()
 }
 [IO.File]::WriteAllLines((Join-Path (Resolve-Path $OutputDirectory).Path "part-$part.txt"),[string[]]$rows,[Text.UTF8Encoding]::new($false))
}

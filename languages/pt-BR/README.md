# Solar 2 em português do Brasil

Baixe a tradução de Solar 2 para português do Brasil para acompanhar as missões e os diálogos no seu idioma. Os textos dos menus e os rótulos da interface também fazem parte do pacote. Esta edição é voltada a quem prefere jogar com a variante brasileira do português e quer consultar as opções do jogo em português.

Para instalar no Windows, extraia o arquivo e mescle a pasta Content com a da instalação de Solar 2. Depois, acrescente o código pt à configuração e selecione português no jogo. Faça uma cópia da configuração e de qualquer tradução que já use pt antes de começar. O guia explica como voltar ao inglês e recuperar a tradução anterior.

**Versão de teste — Verificação no jogo pendente · v002 · `pt`**

- [![Baixar tradução — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.2.0/Solar2-Portugues-Brasil-v002.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Portugues-Brasil-v002.zip)
- [Voltar às traduções](../../README.md#language-pt-br)

## Ajude a melhorar a tradução

Convidamos falantes nativos de português do Brasil, sobretudo quem também domina inglês, a revisar o sentido e a naturalidade da tradução. Jogadores também podem testar o pacote, relatar problemas de exibição ou sugerir um novo idioma. Você não precisa saber programar; se quiser, pode pedir que seu nome de usuário público apareça nos créditos.

No arquivo de tradução, compare o texto em inglês com a versão atual em português. Para propor alterações diretamente em um pull request, edite apenas a coluna translation; mantenha as chaves, o texto em inglês, os marcadores especiais e as quebras de linha. Se não tiver experiência com GitHub, basta abrir uma issue explicando sua sugestão.

- [Ver e editar o arquivo de tradução](TRANSLATIONS.csv)
- [Sugerir uma correção](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)
- [Enviar um relato de teste no jogo](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=language-pack-testing.md)
- [Guia de contribuição (em inglês)](../../CONTRIBUTING.md)

## Como instalar

Solar 2 em português do Brasil v002

1. Feche o jogo. Estas instruções se aplicam apenas à versão testada para Windows. Outras plataformas ainda não foram verificadas. Localize a pasta de instalação que contém Solar2.exe e faça uma cópia de segurança de Documents\My Games\Solar2\config.txt. A pasta Documentos pode ter sido redirecionada, por exemplo, para o OneDrive. Se já houver uma tradução que use pt, faça uma cópia de Content\Languages\strung.pt.txt antes de substituí-la.

2. Extraia o pacote e mescle a pasta Content com a pasta Content da instalação, ao lado de Solar2.exe. O arquivo da tradução deve ficar em Content\Languages\strung.pt.txt. Mantenha o arquivo original strung.en.txt. Os arquivos de fontes originais permanecem inalterados.

3. Abra config.txt e acrescente pt à entrada AvailableLanguages existente. Preserve en e todos os outros códigos já presentes. Por exemplo, se a entrada era AvailableLanguages=en, ela pode ficar AvailableLanguages=en,pt. O jogo usa o código geral pt, sem uma opção separada para o Brasil.

4. Inicie o jogo, selecione português nas configurações e aplique a alteração. Se necessário, feche o jogo e altere a entrada Language existente para Language=pt em config.txt. Salve o arquivo e reinicie o jogo.

5. Para voltar ao inglês, feche o jogo e altere Language para Language=en. Para desinstalar, remova Content\Languages\strung.pt.txt ou restaure a cópia anterior se usava outra tradução com pt. Remova pt de AvailableLanguages somente se nenhuma tradução instalada precisar dele. Você também pode restaurar a cópia de config.txt. Não é necessário restaurar fontes. Se restaurar config.txt, confira se os outros idiomas instalados ainda constam em AvailableLanguages.

Se português não aparecer nas opções, confira se config.txt está na pasta Documentos usada pelo jogo e se há apenas uma entrada AvailableLanguages. Se houver entradas duplicadas, reúna os códigos necessários em uma só, sem perder os outros idiomas. Se o texto continuar em inglês, confira o nome e o local de strung.pt.txt e a entrada Language.

O carregador de textos e a cobertura das fontes originais passaram pelas verificações de dados. Não houve revisão por falantes nativos nem verificação dentro do jogo ou em GPU. A disposição e a renderização dos textos durante o jogo ainda precisam ser verificadas.

## Novidades da versão

Esta versão atualiza a documentação em inglês e português. Os arquivos de tradução usados pelo jogo permanecem inalterados, e a versão anterior continua disponível.

## Relatar um problema

Se encontrar um erro de tradução ou um texto cortado, informe a versão do pacote, a tela ou missão, o texto exibido e o que esperava ver. Se possível, inclua uma captura de tela e informe a resolução usada.

[GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues)

Para instalar vários idiomas compatíveis, acrescente seus códigos à entrada AvailableLanguages existente, separados por vírgulas (por exemplo, AvailableLanguages=en, fr, de, pt). Preserve en e todos os demais códigos que ainda utiliza; não crie uma segunda entrada. Variantes que usam o mesmo código substituem o mesmo arquivo de tradução, portanto não podem ser instaladas simultaneamente. Não combine pacotes que substituem as mesmas fontes Venus.

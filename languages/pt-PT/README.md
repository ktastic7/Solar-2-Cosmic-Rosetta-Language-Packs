# Solar 2 — Português (Portugal)

O pacote de português europeu para Solar 2 traduz os menus, as definições, as instruções e os textos das missões para português de Portugal. Esta versão de pré-visualização não oficial da comunidade destina-se a uma instalação existente do jogo. Não substitui os tipos de letra originais e utiliza o código regional pt-PT, que requer o seletor regional experimental separado.

**Português (Portugal) · v001 · `pt-PT`**

- [Solar2-Portugues-Portugal-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Portugues-Portugal-v001.zip)
- [INSTALL.txt](INSTALL.txt) · [Installation (English)](INSTALL.en.txt)
- [TRANSLATIONS.csv](TRANSLATIONS.csv)
- [Seletor regional (componente separado)](../../regional-selector/README.md)

## Instalação

Solar 2: Cosmic Rosetta — Português (Portugal) v001

O pacote de português europeu para Solar 2 traduz os menus, as definições, as instruções e os textos das missões para português de Portugal. Esta versão de pré-visualização não oficial da comunidade destina-se a uma instalação existente do jogo. Não substitui os tipos de letra originais e utiliza o código regional pt-PT, que requer o seletor regional experimental separado.

A estrutura das traduções foi validada. Foram verificadas alterações do seletor regional em cópias dos ficheiros do jogo. Ainda não foram confirmados todos os comportamentos no jogo, a apresentação visual, outras versões e plataformas ou a revisão por falantes nativos.

1. Feche o Solar 2. Faça cópias de segurança de Documents/My Games/Solar2/config.txt e de Content/Languages/strung.pt-PT.txt, caso já exista. A pasta Documentos poderá estar noutro local.
2. O código pt-PT requer o seletor regional experimental, que não está incluído no ZIP. Consulte https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/tree/main/regional-selector para conhecer as versões de jogo aceites, as verificações, os requisitos, as cópias de segurança e os procedimentos de instalação e reposição. Instale-o apenas numa versão compatível e seguindo as instruções desse componente. Se o instalador rejeitar a versão do jogo, não prossiga.
3. Extraia o ZIP do pacote de idioma. Junte a pasta Content à pasta Content da instalação do jogo, junto de Solar2.exe. Mantenha Content/Languages/strung.en.txt. Não altere o nome de strung.pt-PT.txt.
4. Acrescente pt-PT à linha existente AvailableLanguages de config.txt. Mantenha en e os restantes códigos compatíveis. Separe os códigos por vírgulas, por exemplo AvailableLanguages=en, fr, pt-PT. Não duplique a definição. Inicie o jogo e selecione português (Portugal). Se necessário, feche o jogo, defina Language=pt-PT, guarde e volte a iniciar.
5. Opcional: se já instalou o pacote brasileiro anterior, pode preservar o original Content/Languages/strung.pt.txt e copiar esse ficheiro para Content/Languages/strung.pt-BR.txt. Faça primeiro uma cópia de segurança de qualquer ficheiro de destino existente. Com o seletor regional ativo, acrescente pt-BR à linha AvailableLanguages, por exemplo AvailableLanguages=en, pt-PT, pt-BR. Não é necessário remover o pacote brasileiro anterior; omita o código pt da lista se quiser evitar mostrar a opção antiga duplicada. Este ZIP não inclui o texto brasileiro.

Compatibilidade: O seletor regional modifica dois ficheiros DLL do jogo localmente e é experimental. Não é incluído neste pacote e não é necessário para os pacotes convencionais de códigos com duas letras. O texto de português europeu não substitui os tipos de letra Venus; use preferencialmente os originais. Não instale em simultâneo pacotes que substituem os mesmos tipos de letra.

Desinstalação: Feche o jogo e defina Language=en (ou outro idioma instalado e compatível). Retire pt-PT de AvailableLanguages se já não o utilizar e remova Content/Languages/strung.pt-PT.txt ou reponha a cópia de segurança. Guarde en e todos os outros códigos compatíveis. Se também quiser remover a cópia opcional brasileira regional, retire pt-BR da lista e remova apenas strung.pt-BR.txt ou reponha a respetiva cópia de segurança. Não elimine a versão brasileira convencional nem o ficheiro inglês. Se deixar de utilizar o seletor regional, retire primeiro todos os códigos que dele dependem, escolha um código convencional válido, guarde config.txt e siga o procedimento de reposição do componente. A reposição dos DLL afeta todos os idiomas regionais, incluindo es-ES; não a faça se ainda precisar do seletor. Reinicie o jogo.

Comunique no GitHub erros de tradução, caracteres em falta ou texto cortado, incluindo a versão do pacote, a versão do jogo, o sistema operativo e, se possível, uma captura de ecrã. Falantes nativos de português de Portugal e voluntários que dominem português e inglês são bem-vindos; não são necessários conhecimentos de programação.

https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs

## Contribuir para a tradução

Comunique no GitHub erros de tradução, caracteres em falta ou texto cortado, incluindo a versão do pacote, a versão do jogo, o sistema operativo e, se possível, uma captura de ecrã. Falantes nativos de português de Portugal e voluntários que dominem português e inglês são bem-vindos; não são necessários conhecimentos de programação.

[GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [GitHub pull requests](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/pulls) · [CONTRIBUTING.md](../../CONTRIBUTING.md)

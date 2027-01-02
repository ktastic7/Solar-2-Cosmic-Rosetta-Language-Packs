# Solar 2 — Español (España)

El paquete de español de España para Solar 2 traduce los menús, los ajustes, las instrucciones y los textos de las misiones al castellano. Esta versión preliminar no oficial de la comunidad requiere una instalación existente del juego. Conserva las fuentes originales y utiliza el código regional es-ES, que depende del selector regional experimental independiente.

**Español (España) · v001 · `es-ES`**

- [Solar2-Espanol-Espana-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Espanol-Espana-v001.zip)
- [INSTALL.txt](INSTALL.txt) · [Installation (English)](INSTALL.en.txt)
- [TRANSLATIONS.csv](TRANSLATIONS.csv)
- [Selector regional (componente independiente)](../../regional-selector/README.md)

## Instalación

Solar 2: Cosmic Rosetta — Español (España) v001

El paquete de español de España para Solar 2 traduce los menús, los ajustes, las instrucciones y los textos de las misiones al castellano. Esta versión preliminar no oficial de la comunidad requiere una instalación existente del juego. Conserva las fuentes originales y utiliza el código regional es-ES, que depende del selector regional experimental independiente.

La estructura de las traducciones se ha validado y se han verificado las modificaciones del selector regional sobre copias de los archivos del juego. Quedan pendientes las pruebas visuales dentro del juego, todas las versiones y plataformas, y la revisión completa por hablantes nativos.

1. Cierra Solar 2. Haz copias de seguridad de Documents/My Games/Solar2/config.txt y de Content/Languages/strung.es-ES.txt si ya existe. La carpeta Documentos puede estar en otra ubicación.
2. El código es-ES requiere el selector regional experimental, que no se incluye en el ZIP. Consulta https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/tree/main/regional-selector para conocer las versiones compatibles, la comprobación de archivos, los requisitos, las copias de seguridad y los procedimientos de instalación y restauración. Instala el selector solo en una versión compatible conforme a esas instrucciones. Si el instalador rechaza tu versión, no continúes.
3. Extrae el ZIP del paquete de idioma. Combina la carpeta Content con la carpeta del mismo nombre en la instalación del juego, junto a Solar2.exe. Conserva el archivo original Content/Languages/strung.en.txt. Mantén el nombre strung.es-ES.txt.
4. Añade es-ES a la línea existente AvailableLanguages de config.txt. Conserva en y los demás códigos compatibles. Separa los códigos con comas, por ejemplo AvailableLanguages=en, fr, es-ES. No dupliques la línea.
5. Inicia el juego, selecciona español (España) en los ajustes y aplica el cambio. Si es necesario, cierra el juego, establece Language=es-ES, guarda el archivo y reinicia. Los paquetes convencionales de español de México y Puerto Rico siguen estando disponibles; utilizan el mismo código histórico es entre sí.

Compatibilidad: El selector regional modifica dos DLL del juego de forma local y es experimental. No se incluye en este paquete; los paquetes convencionales de dos letras no lo necesitan. El paquete de español de España no sustituye las fuentes Venus; usa preferiblemente las originales. No instales a la vez varios paquetes que sustituyan las mismas fuentes.

Desinstalación: Cierra el juego, establece Language=en (u otro idioma compatible instalado) y elimina es-ES de AvailableLanguages si ya no lo utilizas. Borra Content/Languages/strung.es-ES.txt o restaura su copia de seguridad. Conserva en y los demás códigos compatibles; no borres el archivo inglés ni los demás paquetes. Si ya no necesitas el selector regional, elimina primero todos los códigos que dependan de él, selecciona un código convencional válido, guarda config.txt y sigue el procedimiento de restauración del selector. Restaurar las DLL desactiva también otros códigos regionales como pt-PT y pt-BR; no restaures las DLL si aún necesitas esos códigos. Reinicia el juego.

Comunica en GitHub los errores de traducción, los caracteres que falten o el texto cortado. Indica la versión del paquete, la versión del juego, el sistema operativo y, si puedes, incluye una captura de pantalla. Se invita a hablantes nativos de español de España y a voluntarios bilingües en español e inglés a colaborar; no hace falta saber programar.

https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs

## Colabora con la traducción

Comunica en GitHub los errores de traducción, los caracteres que falten o el texto cortado. Indica la versión del paquete, la versión del juego, el sistema operativo y, si puedes, incluye una captura de pantalla. Se invita a hablantes nativos de español de España y a voluntarios bilingües en español e inglés a colaborar; no hace falta saber programar.

[GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [GitHub pull requests](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/pulls) · [CONTRIBUTING.md](../../CONTRIBUTING.md)

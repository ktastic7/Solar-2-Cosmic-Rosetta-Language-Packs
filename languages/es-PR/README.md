# Solar 2 en español de Puerto Rico

Descarga la traducción de Solar 2 al español de Puerto Rico para leer los diálogos y seguir las misiones en español. También encontrarás traducidos los menús y los textos de la interfaz que se usan para identificar las opciones del juego. Esta edición está pensada para quienes prefieren la variante puertorriqueña del español.

Para instalarla en Windows, extrae el paquete y combina la carpeta Content con la de Solar 2. Luego añade el código es a la configuración y selecciona español en el juego. Guarda primero una copia de la configuración y de cualquier traducción que use es. La edición de México comparte ese código, por lo que solo puedes tener una variante activa a la vez.

**Versión preliminar — Verificación en el juego pendiente · v002 · `es`**

- [![Descargar traducción — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.2.0/Solar2-Espanol-Puerto-Rico-v002.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Espanol-Puerto-Rico-v002.zip)
- [Volver a las traducciones](../../README.md#language-es-pr)

## Ayuda a mejorar la traducción

Invitamos a hablantes nativos del español de Puerto Rico, especialmente a quienes también dominan el inglés, a revisar la precisión del significado y la naturalidad de la traducción. Los jugadores también pueden probar el paquete, reportar problemas de visualización o proponer un idioma nuevo. No necesitas saber programar; si deseas, puedes pedir que tu nombre de usuario público aparezca en los créditos.

Compara el texto en inglés con la traducción actual en el archivo de traducciones. Para proponer cambios directamente mediante un pull request, edita solo la columna translation; conserva las claves, el texto en inglés, los marcadores especiales y los saltos de línea. Si no tienes experiencia con GitHub, basta con abrir un reporte (issue) con tu propuesta.

- [Ver y editar el archivo de traducción](TRANSLATIONS.csv)
- [Sugerir una corrección](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)
- [Enviar un reporte de pruebas en el juego](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=language-pack-testing.md)
- [Guía de contribución (en inglés)](../../CONTRIBUTING.md)

## Cómo instalar

Solar 2 en español de Puerto Rico v002

1. Cierra el juego. Estas instrucciones se aplican solo a la versión probada para Windows. Otras plataformas siguen sin verificarse. Busca la carpeta de instalación donde está Solar2.exe y guarda una copia de seguridad de Documents\My Games\Solar2\config.txt. Es posible que la carpeta Documentos esté redirigida a otra ubicación, como OneDrive. Si ya tienes una traducción que usa es, guarda una copia de Content\Languages\strung.es.txt antes de reemplazarlo.

2. Extrae el paquete y combina la carpeta Content con la carpeta Content de la instalación, junto a Solar2.exe. El archivo traducido debe quedar en Content\Languages\strung.es.txt. Conserva el archivo original strung.en.txt. Las fuentes originales permanecen sin cambios.

3. Abre config.txt y añade es a la entrada AvailableLanguages existente. Mantén en y cualquier otro código que ya esté allí. Por ejemplo, si la entrada era AvailableLanguages=en, puede quedar como AvailableLanguages=en,es. El juego usa el código general es y no ofrece una opción separada para Puerto Rico.

4. Abre el juego, selecciona español en las opciones de idioma y aplica el cambio. Si hace falta, cierra el juego y cambia la entrada Language existente a Language=es en config.txt. Guarda el archivo y vuelve a iniciar el juego.

5. Para regresar al inglés, cierra el juego y cambia Language a Language=en. Para desinstalar la traducción, elimina Content\Languages\strung.es.txt o restaura la copia anterior si usabas otra traducción con es. Quita es de AvailableLanguages solo si ninguna traducción instalada lo necesita. También puedes restaurar la copia de config.txt. No es necesario restaurar las fuentes. Si restauras config.txt, verifica que los códigos de los demás idiomas instalados sigan allí.

Las variantes de Puerto Rico y México comparten el código es y el nombre del archivo. Instala una sola a la vez. Para cambiar de variante, cierra el juego y reemplaza strung.es.txt con el archivo de la variante que elegiste.

Si no ves español entre las opciones, revisa que hayas editado el config.txt de la carpeta Documentos que usa el juego y que exista una sola entrada AvailableLanguages. Si hay entradas duplicadas, reúne los códigos necesarios en una sola sin perder los demás idiomas. Si el texto sigue en inglés, comprueba dónde quedó strung.es.txt y revisa la entrada Language.

El cargador de texto y la cobertura de las fuentes originales pasaron las comprobaciones de datos. No se ha hecho una revisión por hablantes nativos ni una verificación dentro del juego o en GPU. La presentación y la distribución de los textos durante el juego siguen pendientes de verificación.

## Cambios de esta versión

Esta versión actualiza la documentación en inglés y español. Los archivos de traducción del juego siguen iguales y la versión anterior continúa disponible.

## Informar de un problema

Si notas un error de traducción o un texto que aparece cortado, indica la versión del paquete, la pantalla o misión, el texto que aparece y lo que esperabas ver. Si puedes, incluye una captura de pantalla y la resolución que usas.

[GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues)

Para instalar varios idiomas compatibles, añade sus códigos a la entrada AvailableLanguages existente, separados por comas (por ejemplo, AvailableLanguages=en, fr, de, es). Conserva en y los demás códigos que todavía utilizas; no crees una segunda entrada. Las variantes con el mismo código sustituyen el mismo archivo de traducción, por lo que no se pueden instalar simultáneamente. No combines paquetes que sustituyen las mismas fuentes Venus.

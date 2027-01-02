# Solar 2 en español de México

Descarga la traducción de Solar 2 al español de México para seguir las misiones y leer los diálogos en español. El paquete incluye los textos de los menús y las etiquetas de la interfaz que ayudan a identificar las opciones del juego. Esta edición está dirigida a quienes prefieren la variante mexicana del español al jugar.

En Windows, extrae el paquete y combina su carpeta Content con la de Solar 2. Agrega el código es a la configuración y elige español en el juego. Antes de instalar, guarda una copia de la configuración y de cualquier traducción que ya use es. La edición de Puerto Rico también usa el código es, así que instala una sola variante a la vez.

**Versión preliminar — Verificación en el juego pendiente · v002 · `es`**

- [![Descargar traducción — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.2.0/Solar2-Espanol-Mexico-v002.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Espanol-Mexico-v002.zip)
- [Volver a las traducciones](../../README.md#language-es-mx)

## Ayuda a mejorar la traducción

Invitamos a hablantes nativos del español de México, en especial a quienes también dominan el inglés, a revisar la precisión y naturalidad de la traducción. Los jugadores también pueden probar el paquete, reportar problemas de visualización o proponer un idioma nuevo. No hace falta saber programar; si lo deseas, puedes pedir que tu nombre de usuario público aparezca en los créditos.

Compara el texto en inglés con la traducción actual en el archivo de traducciones. Para proponer cambios directamente mediante un pull request, edita solo la columna translation; conserva las claves, el texto en inglés, los marcadores especiales y los saltos de línea. Si no estás familiarizado con GitHub, basta con abrir un reporte (issue) con tu propuesta.

- [Ver y editar el archivo de traducción](TRANSLATIONS.csv)
- [Sugerir una corrección](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)
- [Enviar un reporte de pruebas en el juego](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=language-pack-testing.md)
- [Guía de contribución (en inglés)](../../CONTRIBUTING.md)

## Cómo instalar

Solar 2 en español de México v002

1. Cierra el juego. Estas instrucciones se aplican solo a la versión probada para Windows. Otras plataformas siguen sin verificarse. Localiza la carpeta de instalación que contiene Solar2.exe y guarda una copia de Documents\My Games\Solar2\config.txt. La carpeta Documentos puede estar redirigida, por ejemplo, a OneDrive. Si ya tienes una traducción que usa es, respalda Content\Languages\strung.es.txt antes de reemplazarlo.

2. Extrae el paquete y combina la carpeta Content con la carpeta Content de la instalación, junto a Solar2.exe. El archivo traducido debe quedar en Content\Languages\strung.es.txt. Conserva el archivo original strung.en.txt. Las fuentes originales se mantienen sin cambios.

3. Abre config.txt y agrega es a la entrada AvailableLanguages existente. Conserva en y los demás códigos que ya aparezcan. Por ejemplo, si la entrada era AvailableLanguages=en, puede quedar como AvailableLanguages=en,es. El juego solo muestra el código general es y no tiene un selector regional para México.

4. Inicia el juego, selecciona español en las opciones de idioma y aplica el cambio. Si hace falta, cierra el juego y cambia la entrada Language existente a Language=es en config.txt. Guarda el archivo y reinicia el juego.

5. Para volver al inglés, cierra el juego y cambia Language a Language=en. Para desinstalar la traducción, elimina Content\Languages\strung.es.txt o restaura la copia anterior si usabas otra traducción con es. Quita es de AvailableLanguages solo si ninguna traducción instalada lo necesita. También puedes restaurar la copia de config.txt. No hace falta restaurar las fuentes. Si restauras config.txt, comprueba que sigan presentes los códigos de los demás idiomas instalados.

Las variantes de México y Puerto Rico usan el mismo código es y el mismo nombre de archivo. Instala solo una a la vez. Para cambiar de variante, cierra el juego y reemplaza strung.es.txt con el archivo de la variante elegida.

Si español no aparece en las opciones, comprueba que editaste el config.txt de la carpeta Documentos que usa el juego y que solo hay una entrada AvailableLanguages. Si hay entradas duplicadas, reúne los códigos necesarios en una sola sin perder los demás idiomas. Si el texto sigue en inglés, revisa la ubicación de strung.es.txt y la entrada Language.

El cargador de texto y la cobertura de las fuentes originales pasaron las comprobaciones de datos. No se ha realizado una revisión por hablantes nativos ni una verificación dentro del juego o en GPU. La presentación y la distribución de los textos durante el juego siguen pendientes de verificación.

## Cambios de esta versión

Esta versión actualiza la documentación en inglés y español. Los archivos de traducción del juego siguen iguales y la versión anterior continúa disponible.

## Reportar un problema

Si encuentras un error de traducción o un texto recortado, indica la versión del paquete, la pantalla o misión, el texto que aparece y lo que esperabas ver. Si puedes, incluye una captura de pantalla y la resolución que usas.

[GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues)

Para instalar varios idiomas compatibles, agrega sus códigos a la entrada AvailableLanguages existente, separados por comas (por ejemplo, AvailableLanguages=en, fr, de, es). Conserva en y todos los demás códigos que sigas utilizando; no crees una segunda entrada. Las variantes que usan el mismo código reemplazan el mismo archivo de traducción, por lo que no pueden instalarse al mismo tiempo. No combines paquetes que reemplazan las mismas fuentes Venus.

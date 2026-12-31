# Solar 2: Cosmic Rosetta

Cosmic Rosetta collects community translations and language patches for Solar 2 in one place. Each pack adds a language to an existing copy of the game, including localized menus, interface text, missions and dialogue. No game executable or complete game is included. Visit the [Solar 2 Strategy Guide](https://solar2.standardof.net/).

**Collection v0.2.0 — preview.** This release adds full localized instructions and an English copy to every ZIP. The translation files and included fonts are unchanged from v0.1.0. Pick your language below to read more and download the corresponding patch.

## Help Translate Solar 2

We welcome **native speakers**, especially volunteers who also speak English and can compare the English reference with existing translations. Help review wording and gameplay meaning, correct a single typo, test text and fonts in-game, or propose a new language or regional variant. You do not need programming experience.

- [Suggest a translation correction](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) or [choose another issue template](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new/choose) for new languages, rendering problems and testing reports. A screenshot and explanation are welcome even if you do not know the string key.
- Review the editable translation source linked under each language below. A GitHub pull request is another way to suggest an improvement. See the [contribution guide](CONTRIBUTING.md), which explains how to edit the translation column without altering game keys, English reference text or formatting tokens.
- If you would like to test a language pack, [submit an in-game test report](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=language-pack-testing.md). Native-speaker and in-game visual checks are still pending for the previews.
- Recognition in the [contributors list](CONTRIBUTORS.md) is optional; let us know if you want to be credited by your public GitHub handle or chosen name and role.

Editable translation source is now maintained as human-readable UTF-8 CSV files, with English reference text beside each translation. They are not installed directly into Solar 2. Maintainers build and independently review new packages when they are ready for release; merging a contribution does not automatically publish a ZIP. Historical v0.1.0 and v0.2.0 archives, checksums and download links remain unchanged, including existing legacy paths in the repository for link compatibility. Future ZIPs will be distributed only as versioned [GitHub Releases](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases) assets.

The [source registry](source-registry.json) describes editable locales and build modes. The [language registry](language-registry.json) tracks the currently published pack versions and downloads.

## Available languages

| Language | Native language | Game code | Package |
| --- | --- | --- | --- |
| Arabic (phonetic Latin) | [العربية بالحروف اللاتينية](#language-ar-latn) | `ar` | v003 |
| Arabic (Arabic script) | [العربية](#language-ar) | `ar` | v003 |
| Bengali (Bangladesh) | [বাংলা (বাংলাদেশ)](#language-bn-bd) | `bn` | v002 |
| Portuguese (Brazil) | [Português do Brasil](#language-pt-br) | `pt` | v002 |
| Russian | [Русский](#language-ru) | `ru` | v002 |
| Spanish (Mexico) | [Español de México](#language-es-mx) | `es` | v002 |
| Spanish (Puerto Rico) | [Español de Puerto Rico](#language-es-pr) | `es` | v002 |
| Tagalog | [Tagalog](#language-tl) | `tl` | v002 |
| Simplified Chinese | [简体中文](#language-zh-hans) | `zh` | v003 |


[Latest collection release](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/tag/v0.2.0) · [Checksums](releases/v0.2.0/SHA256SUMS.txt) · [Language registry](language-registry.json) · [Previous collection v0.1.0](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/tag/v0.1.0)


<a name="language-ar-latn"></a>

## Solar 2 بالعربية المكتوبة بحروف لاتينية (Arabizi)

تقدم حزمة Solar 2 العربية بالحروف اللاتينية نصوص القوائم والمهام والحوارات وعناصر الواجهة بالعربية المكتوبة بحروف لاتينية، وهو أسلوب كتابة يُعرف أيضاً بالعربيزي (Arabizi). تناسب هذه النسخة من يفضل قراءة تمثيل النطق بالحروف اللاتينية. قد تختلف طريقة قراءة الكلمات باختلاف اللهجة وطريقة كتابة الأصوات، لذا راجع ملاحظات الإصدار قبل اختيارها.

لتجربة الترجمة، نزّل حزمة العربية بالحروف اللاتينية من قائمة الإصدارات واقرأ INSTALL.txt. بعد نسخ مجلد Content إلى مجلد اللعبة وإضافة ar إلى الإعدادات، اختر العربية في قائمة اللغة. تستخدم هذه النسخة خطوط اللعبة الأصلية، وتشترك مع نسخة الخط العربي في الرمز والملف نفسيهما، لذلك احتفظ بنسخة من الملف السابق قبل التبديل.

**نسخة معاينة · v003 · `ar`**

- [تنزيل الحزمة](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Arabic-Latin-v003.zip)
- [دليل التثبيت](languages/ar-Latn/README.md)

هل تتقن العربية والإنجليزية، أو ترغب في تجربة الحزمة؟ ساعدنا في تحسين العربيزي من خلال [اقتراح تصحيح](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [مراجعة الترجمات](languages/ar-Latn/TRANSLATIONS.csv).


<a name="language-ar"></a>

## تعريب Solar 2 بالخط العربي

تتيح حزمة العربية بالخط العربي في Solar 2 قراءة نصوص القوائم والمهام والحوارات وعناصر الواجهة بالعربية. اختر هذه النسخة إذا كنت تفضل قراءة النص بالحروف العربية. تتضمن الحزمة ملفات خطوط بديلة لعرض الحروف، ويظل عرض النص داخل اللعبة بحاجة إلى اختبار، خصوصاً عند اجتماع العربية واللاتينية في سطر واحد.

لتثبيت الترجمة، نزّل حزمة الخط العربي من قائمة الإصدارات واقرأ ملف INSTALL.txt. أغلق اللعبة واحتفظ بنسخة من الإعدادات والخطوط الأصلية قبل دمج مجلد Content. بعد إضافة الرمز ar إلى الإعدادات، يمكنك اختيار العربية من قائمة اللغة. تشترك النسختان العربية واللاتينية في الرمز نفسه، لذلك اختر واحدة فقط.

**نسخة تجريبية · v003 · `ar`**

- [تنزيل الحزمة](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Arabic-Script-v003.zip)
- [دليل التثبيت](languages/ar/README.md)

هل تتقن العربية والإنجليزية، أو تستطيع تجربة الحزمة في اللعبة؟ ساعدنا في تحسين التعريب من خلال [اقتراح تصحيح](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [مراجعة الترجمات](languages/ar/TRANSLATIONS.csv).


<a name="language-bn-bd"></a>

## Solar 2-এর বাংলা অনুবাদ (বাংলাদেশ)

Solar 2-এর বাংলা (বাংলাদেশ) অনুবাদ প্যাক দিয়ে গেমের মেনু, মিশনের লেখা, সংলাপ ও ইন্টারফেসের বিভিন্ন অংশ বাংলায় পড়তে পারবেন। বাংলাদেশের বাংলা ব্যবহার করে তৈরি প্যাকটির সঙ্গে বাংলা অক্ষর ও যুক্তরূপ দেখানোর জন্য প্রয়োজনীয় ফন্টও রয়েছে। আগে থেকে তৈরি শব্দের গ্লিফ ব্যবহার করায় চলমান অবস্থায় তৈরি হওয়া সব শব্দের যুক্তরূপ সমর্থিত নাও হতে পারে।

বাংলা অনুবাদ ব্যবহার করতে রিলিজ তালিকা থেকে প্যাকটি ডাউনলোড করে INSTALL.txt পড়ুন। গেম বন্ধ করে সেটিংস ও আসল ফন্টের ব্যাকআপ রাখুন, তারপর Content ফোল্ডারটি গেমের ফোল্ডারে মেশান। config.txt-এ bn যোগ করে গেমের সেটিংস থেকে বাংলা নির্বাচন করুন। গেমের ভেতরে লেখার বিন্যাস এখনও যাচাই করা হয়নি।

**পরীক্ষামূলক প্রিভিউ · v002 · `bn`**

- [প্যাক ডাউনলোড করুন](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Bengali-Bangladesh-v002.zip)
- [ইনস্টল নির্দেশিকা](languages/bn-BD/README.md)

বাংলা ও ইংরেজিতে দক্ষ, অথবা গেমে বাংলা প্যাকটি পরীক্ষা করতে চান? অনুবাদ উন্নত করতে সাহায্য করুন: [সংশোধনের প্রস্তাব দিন](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [অনুবাদ পর্যালোচনা করুন](languages/bn-BD/TRANSLATIONS.csv).


<a name="language-pt-br"></a>

## Solar 2 em português do Brasil

Baixe a tradução de Solar 2 para português do Brasil para acompanhar as missões e os diálogos no seu idioma. Os textos dos menus e os rótulos da interface também fazem parte do pacote. Esta edição é voltada a quem prefere jogar com a variante brasileira do português e quer consultar as opções do jogo em português.

Para instalar no Windows, extraia o arquivo e mescle a pasta Content com a da instalação de Solar 2. Depois, acrescente o código pt à configuração e selecione português no jogo. Faça uma cópia da configuração e de qualquer tradução que já use pt antes de começar. O guia explica como voltar ao inglês e recuperar a tradução anterior.

**Versão de teste — Verificação no jogo pendente · v002 · `pt`**

- [Baixar tradução](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Portuguese-Brazil-v002.zip)
- [Guia de instalação](languages/pt-BR/README.md)

Fala português do Brasil e inglês ou pode testar a tradução no jogo? Ajude a melhorar o pacote: [sugira uma correção](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [revise as traduções](languages/pt-BR/TRANSLATIONS.csv).


<a name="language-ru"></a>

## Solar 2 на русском языке

Русский патч для Solar 2 помогает читать меню, описания заданий, диалоги и элементы интерфейса на русском языке. Пакет Rosetta добавляет русский язык в список доступных языков игры. Он использует исходные шрифты Solar 2, поэтому заменять файлы шрифтов при установке не нужно. Руководство предназначено для проверенной сборки игры под Windows.

На странице выпусков найдите русский пакет и скачайте ZIP. Перед установкой закройте игру и сохраните копию config.txt, а также файла strung.ru.txt, если русский патч уже установлен. Распакуйте архив и объедините папку Content с папкой рядом с Solar2.exe. Затем добавьте ru в список AvailableLanguages и выберите русский язык в настройках. Отображение текста и удобство чтения непосредственно в игре ещё требуют проверки.

**Предварительная версия — проверка в игре ещё предстоит · v002 · `ru`**

- [Скачать русский патч](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Russian-v002.zip)
- [Инструкция по установке](languages/ru/README.md)

Хорошо владеете русским и английским или хотите проверить пакет в игре? Помогите улучшить перевод: [предложите исправление](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [проверьте перевод](languages/ru/TRANSLATIONS.csv).


<a name="language-es-mx"></a>

## Solar 2 en español de México

Descarga la traducción de Solar 2 al español de México para seguir las misiones y leer los diálogos en español. El paquete incluye los textos de los menús y las etiquetas de la interfaz que ayudan a identificar las opciones del juego. Esta edición está dirigida a quienes prefieren la variante mexicana del español al jugar.

En Windows, extrae el paquete y combina su carpeta Content con la de Solar 2. Agrega el código es a la configuración y elige español en el juego. Antes de instalar, guarda una copia de la configuración y de cualquier traducción que ya use es. La edición de Puerto Rico también usa el código es, así que instala una sola variante a la vez.

**Versión preliminar — Verificación en el juego pendiente · v002 · `es`**

- [Descargar traducción](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Spanish-Mexico-v002.zip)
- [Guía de instalación](languages/es-MX/README.md)

¿Hablas español de México e inglés, o puedes probar el paquete en el juego? Ayúdanos a mejorar la traducción: [sugiere una corrección](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [revisa las traducciones](languages/es-MX/TRANSLATIONS.csv).


<a name="language-es-pr"></a>

## Solar 2 en español de Puerto Rico

Descarga la traducción de Solar 2 al español de Puerto Rico para leer los diálogos y seguir las misiones en español. También encontrarás traducidos los menús y los textos de la interfaz que se usan para identificar las opciones del juego. Esta edición está pensada para quienes prefieren la variante puertorriqueña del español.

Para instalarla en Windows, extrae el paquete y combina la carpeta Content con la de Solar 2. Luego añade el código es a la configuración y selecciona español en el juego. Guarda primero una copia de la configuración y de cualquier traducción que use es. La edición de México comparte ese código, por lo que solo puedes tener una variante activa a la vez.

**Versión preliminar — Verificación en el juego pendiente · v002 · `es`**

- [Descargar traducción](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Spanish-PuertoRico-v002.zip)
- [Guía de instalación](languages/es-PR/README.md)

¿Hablas español de Puerto Rico e inglés, o puedes probar el paquete en el juego? Ayúdanos a mejorar la traducción: [sugiere una corrección](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [revisa las traducciones](languages/es-PR/TRANSLATIONS.csv).


<a name="language-tl"></a>

## Solar 2 sa Tagalog

Sa Tagalog na patch ng Solar 2, mababasa mo sa Tagalog ang mga menu, paglalarawan ng mga misyon, diyalogo, at iba pang bahagi ng interface. Idinaragdag ng Rosetta pack ang Tagalog sa mga wikang mapipili sa laro. Ginagamit nito ang orihinal na mga font ng Solar 2, kaya hindi kailangang palitan ang mga iyon. Para sa sinuring build ng laro sa Windows ang gabay na ito.

Hanapin ang Tagalog pack sa listahan ng mga release at i-download ang ZIP. Bago mag-install, isara ang laro at magtabi ng backup ng config.txt at ng dating strung.tl.txt kung mayroon. Pagkatapos i-extract ang ZIP, pagsamahin ang Content folder nito at ang Content folder sa tabi ng Solar2.exe. Idagdag ang tl sa AvailableLanguages at piliin ang Tagalog sa Settings. Hindi pa nasusuri ang ayos ng teksto habang tumatakbo ang laro.

**Preview — hinihintay ang pagsusuri sa laro · v002 · `tl`**

- [I-download ang Tagalog patch](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Tagalog-v002.zip)
- [Gabay sa pag-install](languages/tl/README.md)

Mahusay ka ba sa Tagalog at English, o maaari mong subukan ang pack sa laro? Tumulong sa pagpapahusay ng salin: [magmungkahi ng pagwawasto](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [suriin ang salin](languages/tl/TRANSLATIONS.csv).


<a name="language-zh-hans"></a>

## Solar 2 简体中文

Solar 2 简体中文补丁为游戏菜单、任务说明、对话和界面文字提供简体中文译文。Rosetta 语言包基于用户提供的社区中文译稿。此包目前仍属实验性预览，已通过数据和字体图集检查，但游戏内排版、不同显卡上的表现和母语审校仍需验证。请先确认适用的 Windows 构建版本，再决定是否安装。

在项目的发行列表中找到简体中文包，下载 ZIP 并阅读 INSTALL.txt。安装前请备份 config.txt、已有的中文语言文件和游戏原始字体。解压后，将 Content 合并到 Solar2.exe 所在目录，再在 AvailableLanguages 中加入 zh。启动游戏后可在设置中选择中文；如设置未生效，可退出游戏后修改配置。此包会替换四个字体文件，切换其他字体补丁前请先恢复原字体。

**实验性预览版，等待游戏内验证 · v003 · `zh`**

- [下载简体中文补丁](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Simplified-Chinese-v003.zip)
- [安装指南](languages/zh-Hans/README.md)

熟悉中文和英语，或愿意在游戏中测试语言包？欢迎帮助我们改进译文： [提出修正建议](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [审校译文](languages/zh-Hans/TRANSLATIONS.csv).

## Installation and compatibility (English)

Every ZIP includes `INSTALL.txt` in the language of the pack and `INSTALL.en.txt` in English. The localized guides above contain the complete installation, uninstall and troubleshooting instructions. Close the game and back up your configuration, any existing same-code language file, and all four original Venus fonts before installing any font-replacing pack. An existing Windows installation is required; other platforms and builds are unverified.

The packages passed archive integrity, checksum and 569-key structural checks in the prior release; the worker also checked the game's managed text loader and font coverage. Actual in-game visual layout, GPU loading/rendering and native-speaker sign-off remain pending. Version v0.2.0 changes installation documentation only; each game payload is byte-identical to the preceding release.

- Both Arabic variants use `ar`; both Spanish variants use `es`. Install only one variant of each at a time.
- Arabic Latin is an informal phonetic transliteration. Arabic script is experimental and may have wrapping or mixed-direction text problems.
- Bengali uses pre-rendered shaped word glyphs; dynamic text outside the prepared vocabulary is not verified. Allow approximately 152 MB for extraction.
- Arabic script, Bengali and Simplified Chinese replace the same four shared Venus font files. Do not stack font-replacing packs. Restore the original fonts before switching.
- Simplified Chinese builds on the community Chinese translation supplied to the project. Attribution is preserved.

## Previous releases and feedback

For historical packages and their checksums, see [all releases](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases). The [language registry](language-registry.json) identifies the latest version, locale, game code and documentation path for each pack.

Please [open an issue](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues) with the package filename/version, game version, operating system, relevant screen or mission, steps to reproduce and a screenshot if possible.

Solar 2 and its original assets belong to their respective rights holders. This repository distributes community patches only; no rights to the base game are granted.

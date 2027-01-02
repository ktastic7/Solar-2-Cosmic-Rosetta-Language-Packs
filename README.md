# Solar 2: Cosmic Rosetta

Cosmic Rosetta collects community translations and language patches for Solar 2 in one place. Each pack adds a language to an existing copy of the game, including localized menus, interface text, missions and dialogue. No game executable or complete game is included. Visit the [Solar 2 Strategy Guide](https://solar2.standardof.net/).

**Collection v0.4.0 — preview.** Adds nine new language variants, for 44 packs in total. All 35 earlier packs remain available from their original v0.2.0 and v0.3.0 downloads. Pick your language below for localized instructions and downloads.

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
| Amharic | [አማርኛ](#language-am) | `am` | v001 |
| Belarusian | [Беларуская](#language-be) | `be` | v001 |
| Czech | [Čeština](#language-cs) | `cs` | v001 |
| Dutch | [Nederlands](#language-nl) | `nl` | v001 |
| French | [Français](#language-fr) | `fr` | v001 |
| German | [Deutsch](#language-de) | `de` | v001 |
| Gujarati | [ગુજરાતી](#language-gu) | `gu` | v001 |
| Hausa | [Hausa](#language-ha) | `ha` | v001 |
| Hindi | [हिन्दी](#language-hi) | `hi` | v001 |
| Hungarian | [Magyar](#language-hu) | `hu` | v001 |
| Indonesian | [Bahasa Indonesia](#language-id) | `id` | v001 |
| Persian (Iran) | [فارسی (ایران)](#language-fa-ir) | `fa` | v001 |
| Italian | [Italiano](#language-it) | `it` | v001 |
| Japanese | [日本語](#language-ja) | `ja` | v001 |
| Kazakh | [Қазақша](#language-kk) | `kk` | v001 |
| Korean | [한국어](#language-ko) | `ko` | v001 |
| Malay | [Bahasa Melayu](#language-ms) | `ms` | v001 |
| Polish | [Polski](#language-pl) | `pl` | v001 |
| Romanian | [Română](#language-ro) | `ro` | v001 |
| Swahili | [Kiswahili](#language-sw) | `sw` | v001 |
| Traditional Chinese (Taiwan) | [繁體中文（臺灣）](#language-zh-hant-tw) | `zh` | v001 |
| Turkish | [Türkçe](#language-tr) | `tr` | v001 |
| Ukrainian | [Українська](#language-uk) | `uk` | v001 |
| Urdu | [اردو](#language-ur) | `ur` | v001 |
| Uzbek | [Oʻzbekcha](#language-uz) | `uz` | v001 |
| Vietnamese | [Tiếng Việt](#language-vi) | `vi` | v001 |
| Bulgarian | [Български](#language-bg) | `bg` | v001 |
| Danish | [Dansk](#language-da) | `da` | v001 |
| Finnish | [Suomi](#language-fi) | `fi` | v001 |
| Greek | [Ελληνικά](#language-el) | `el` | v001 |
| Norwegian Bokmål | [Norsk bokmål](#language-nb) | `nb` | v001 |
| Portuguese (Portugal) | [Português europeu](#language-pt-pt) | `pt-PT` | v001 |
| Spanish (Spain) | [Español de España](#language-es-es) | `es-ES` | v001 |
| Swedish | [Svenska](#language-sv) | `sv` | v001 |
| Thai | [ภาษาไทย](#language-th) | `th` | v001 |


[Latest collection release](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/tag/v0.4.0) · [New-pack checksums](releases/v0.4.0/SHA256SUMS.txt) · [Previous collection v0.3.0](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/tag/v0.3.0) · [Previous collection v0.2.0](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/tag/v0.2.0) · [Language registry](language-registry.json) · [Previous collection v0.1.0](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/tag/v0.1.0)


<a name="language-ar-latn"></a>

## Solar 2 بالعربية المكتوبة بحروف لاتينية (Arabizi)

تقدم حزمة Solar 2 العربية بالحروف اللاتينية نصوص القوائم والمهام والحوارات وعناصر الواجهة بالعربية المكتوبة بحروف لاتينية، وهو أسلوب كتابة يُعرف أيضاً بالعربيزي (Arabizi). تناسب هذه النسخة من يفضل قراءة تمثيل النطق بالحروف اللاتينية. قد تختلف طريقة قراءة الكلمات باختلاف اللهجة وطريقة كتابة الأصوات، لذا راجع ملاحظات الإصدار قبل اختيارها.

لتجربة الترجمة، نزّل حزمة العربية بالحروف اللاتينية من قائمة الإصدارات واقرأ INSTALL.txt. بعد نسخ مجلد Content إلى مجلد اللعبة وإضافة ar إلى الإعدادات، اختر العربية في قائمة اللغة. تستخدم هذه النسخة خطوط اللعبة الأصلية، وتشترك مع نسخة الخط العربي في الرمز والملف نفسيهما، لذلك احتفظ بنسخة من الملف السابق قبل التبديل.

**نسخة معاينة · v003 · `ar`**

- [تنزيل الحزمة](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Arabizi-v003.zip)
- [دليل التثبيت](languages/ar-Latn/README.md)

هل تتقن العربية والإنجليزية، أو ترغب في تجربة الحزمة؟ ساعدنا في تحسين العربيزي من خلال [اقتراح تصحيح](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [مراجعة الترجمات](languages/ar-Latn/TRANSLATIONS.csv).


لتثبيت عدة لغات ذات رموز مختلفة، افصل الرموز بفواصل إنجليزية في سطر AvailableLanguages الموجود، مثل AvailableLanguages=en, fr, de, ar إذا كانت الإنجليزية والفرنسية والألمانية والعربية مثبتة بالفعل. احتفظ بالرمز en وبقية رموز اللغات المثبتة، ولا تنشئ سطراً آخر. نسختا العربية بالحروف اللاتينية وبالخط العربي تشتركان في الرمز ar والملف strung.ar.txt، فلا يمكن تثبيتهما معاً. لا تستبدل هذه الحزمة الخطوط، لكن ملفات Venus مشتركة بين اللغات؛ لا تجمع حزم الخطوط المخصصة المختلفة واستعد ملفات Venus الأصلية الأربعة قبل التبديل بينها. لم تُختبر جميع تركيبات اللغات والخطوط.

<a name="language-ar"></a>

## تعريب Solar 2 بالخط العربي

تتيح حزمة العربية بالخط العربي في Solar 2 قراءة نصوص القوائم والمهام والحوارات وعناصر الواجهة بالعربية. اختر هذه النسخة إذا كنت تفضل قراءة النص بالحروف العربية. تتضمن الحزمة ملفات خطوط بديلة لعرض الحروف، ويظل عرض النص داخل اللعبة بحاجة إلى اختبار، خصوصاً عند اجتماع العربية واللاتينية في سطر واحد.

لتثبيت الترجمة، نزّل حزمة الخط العربي من قائمة الإصدارات واقرأ ملف INSTALL.txt. أغلق اللعبة واحتفظ بنسخة من الإعدادات والخطوط الأصلية قبل دمج مجلد Content. بعد إضافة الرمز ar إلى الإعدادات، يمكنك اختيار العربية من قائمة اللغة. تشترك النسختان العربية واللاتينية في الرمز نفسه، لذلك اختر واحدة فقط.

**نسخة تجريبية · v003 · `ar`**

- [تنزيل الحزمة](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Al-Arabiyya-v003.zip)
- [دليل التثبيت](languages/ar/README.md)

هل تتقن العربية والإنجليزية، أو تستطيع تجربة الحزمة في اللعبة؟ ساعدنا في تحسين التعريب من خلال [اقتراح تصحيح](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [مراجعة الترجمات](languages/ar/TRANSLATIONS.csv).


لتثبيت عدة لغات ذات رموز مختلفة، افصل الرموز بفواصل إنجليزية في سطر AvailableLanguages الموجود، مثل AvailableLanguages=en, fr, de, ar إذا كانت هذه اللغات مثبتة بالفعل. احتفظ بالرمز en وبقية رموز اللغات المثبتة، ولا تنشئ سطراً آخر. نسختا العربية تشتركان في الرمز ar والملف strung.ar.txt، لذا لا يمكن تثبيتهما معاً. تستخدم جميع اللغات ملفات Venus المشتركة؛ لا تجمع حزم الخطوط المخصصة المختلفة، واستعد ملفات Venus الأصلية الأربعة قبل التبديل إلى حزمة خطوط أخرى. لم تُختبر جميع تركيبات اللغات والخطوط.

<a name="language-bn-bd"></a>

## Solar 2-এর বাংলা অনুবাদ (বাংলাদেশ)

Solar 2-এর বাংলা (বাংলাদেশ) অনুবাদ প্যাক দিয়ে গেমের মেনু, মিশনের লেখা, সংলাপ ও ইন্টারফেসের বিভিন্ন অংশ বাংলায় পড়তে পারবেন। বাংলাদেশের বাংলা ব্যবহার করে তৈরি প্যাকটির সঙ্গে বাংলা অক্ষর ও যুক্তরূপ দেখানোর জন্য প্রয়োজনীয় ফন্টও রয়েছে। আগে থেকে তৈরি শব্দের গ্লিফ ব্যবহার করায় চলমান অবস্থায় তৈরি হওয়া সব শব্দের যুক্তরূপ সমর্থিত নাও হতে পারে।

বাংলা অনুবাদ ব্যবহার করতে রিলিজ তালিকা থেকে প্যাকটি ডাউনলোড করে INSTALL.txt পড়ুন। গেম বন্ধ করে সেটিংস ও আসল ফন্টের ব্যাকআপ রাখুন, তারপর Content ফোল্ডারটি গেমের ফোল্ডারে মেশান। config.txt-এ bn যোগ করে গেমের সেটিংস থেকে বাংলা নির্বাচন করুন। গেমের ভেতরে লেখার বিন্যাস এখনও যাচাই করা হয়নি।

**পরীক্ষামূলক প্রিভিউ · v002 · `bn`**

- [প্যাক ডাউনলোড করুন](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Bangla-Bangladesh-v002.zip)
- [ইনস্টল নির্দেশিকা](languages/bn-BD/README.md)

বাংলা ও ইংরেজিতে দক্ষ, অথবা গেমে বাংলা প্যাকটি পরীক্ষা করতে চান? অনুবাদ উন্নত করতে সাহায্য করুন: [সংশোধনের প্রস্তাব দিন](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [অনুবাদ পর্যালোচনা করুন](languages/bn-BD/TRANSLATIONS.csv).


একাধিক ভিন্ন কোডের ভাষা ইনস্টল করতে বিদ্যমান AvailableLanguages লাইনে ইংরেজি কমা দিয়ে কোডগুলো আলাদা করুন। যেমন, সবগুলো ভাষা ইনস্টল থাকলে AvailableLanguages=en, fr, de, bn লিখতে পারেন। en এবং অন্য ইনস্টল করা ভাষার কোড রেখে দিন; দ্বিতীয় AvailableLanguages লাইন তৈরি করবেন না। একই গেম কোড ও strung ফাইল ব্যবহার করে এমন দুইটি ভাষার সংস্করণ একসঙ্গে ইনস্টল করা যায় না। সব ভাষা একই Venus ফন্ট ব্যবহার করে, তাই ভিন্ন কাস্টম ফন্টের প্যাক একসঙ্গে বসাবেন না। অন্য ফন্ট প্যাকে যাওয়ার আগে আসল চারটি Venus ফন্ট ফিরিয়ে আনুন। সব ভাষা ও ফন্টের সমন্বয় পরীক্ষা করা হয়নি।

<a name="language-pt-br"></a>

## Solar 2 em português do Brasil

Baixe a tradução de Solar 2 para português do Brasil para acompanhar as missões e os diálogos no seu idioma. Os textos dos menus e os rótulos da interface também fazem parte do pacote. Esta edição é voltada a quem prefere jogar com a variante brasileira do português e quer consultar as opções do jogo em português.

Para instalar no Windows, extraia o arquivo e mescle a pasta Content com a da instalação de Solar 2. Depois, acrescente o código pt à configuração e selecione português no jogo. Faça uma cópia da configuração e de qualquer tradução que já use pt antes de começar. O guia explica como voltar ao inglês e recuperar a tradução anterior.

**Versão de teste — Verificação no jogo pendente · v002 · `pt`**

- [Baixar tradução](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Portugues-Brasil-v002.zip)
- [Guia de instalação](languages/pt-BR/README.md)

Fala português do Brasil e inglês ou pode testar a tradução no jogo? Ajude a melhorar o pacote: [sugira uma correção](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [revise as traduções](languages/pt-BR/TRANSLATIONS.csv).


Para instalar vários idiomas compatíveis, acrescente seus códigos à entrada AvailableLanguages existente, separados por vírgulas (por exemplo, AvailableLanguages=en, fr, de, pt). Preserve en e todos os demais códigos que ainda utiliza; não crie uma segunda entrada. Variantes que usam o mesmo código substituem o mesmo arquivo de tradução, portanto não podem ser instaladas simultaneamente. Não combine pacotes que substituem as mesmas fontes Venus.

<a name="language-ru"></a>

## Solar 2 на русском языке

Русский патч для Solar 2 помогает читать меню, описания заданий, диалоги и элементы интерфейса на русском языке. Пакет Rosetta добавляет русский язык в список доступных языков игры. Он использует исходные шрифты Solar 2, поэтому заменять файлы шрифтов при установке не нужно. Руководство предназначено для проверенной сборки игры под Windows.

На странице выпусков найдите русский пакет и скачайте ZIP. Перед установкой закройте игру и сохраните копию config.txt, а также файла strung.ru.txt, если русский патч уже установлен. Распакуйте архив и объедините папку Content с папкой рядом с Solar2.exe. Затем добавьте ru в список AvailableLanguages и выберите русский язык в настройках. Отображение текста и удобство чтения непосредственно в игре ещё требуют проверки.

**Предварительная версия — проверка в игре ещё предстоит · v002 · `ru`**

- [Скачать русский патч](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Russkiy-v002.zip)
- [Инструкция по установке](languages/ru/README.md)

Хорошо владеете русским и английским или хотите проверить пакет в игре? Помогите улучшить перевод: [предложите исправление](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [проверьте перевод](languages/ru/TRANSLATIONS.csv).


Если установлено несколько языковых пакетов, добавляйте их коды в одну существующую строку AvailableLanguages через запятую, например AvailableLanguages=en, fr, de, ru (если французский и немецкий пакеты уже установлены). Сохраните en и другие установленные коды. Пакеты с одинаковым игровым кодом заменяют один и тот же языковой файл; разные пакеты с собственными шрифтами могут перезаписывать одни и те же четыре файла Venus. Не смешивайте непроверенные наборы шрифтов; перед сменой такого пакета восстановите исходные шрифты.

<a name="language-es-mx"></a>

## Solar 2 en español de México

Descarga la traducción de Solar 2 al español de México para seguir las misiones y leer los diálogos en español. El paquete incluye los textos de los menús y las etiquetas de la interfaz que ayudan a identificar las opciones del juego. Esta edición está dirigida a quienes prefieren la variante mexicana del español al jugar.

En Windows, extrae el paquete y combina su carpeta Content con la de Solar 2. Agrega el código es a la configuración y elige español en el juego. Antes de instalar, guarda una copia de la configuración y de cualquier traducción que ya use es. La edición de Puerto Rico también usa el código es, así que instala una sola variante a la vez.

**Versión preliminar — Verificación en el juego pendiente · v002 · `es`**

- [Descargar traducción](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Espanol-Mexico-v002.zip)
- [Guía de instalación](languages/es-MX/README.md)

¿Hablas español de México e inglés, o puedes probar el paquete en el juego? Ayúdanos a mejorar la traducción: [sugiere una corrección](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [revisa las traducciones](languages/es-MX/TRANSLATIONS.csv).


Para instalar varios idiomas compatibles, agrega sus códigos a la entrada AvailableLanguages existente, separados por comas (por ejemplo, AvailableLanguages=en, fr, de, es). Conserva en y todos los demás códigos que sigas utilizando; no crees una segunda entrada. Las variantes que usan el mismo código reemplazan el mismo archivo de traducción, por lo que no pueden instalarse al mismo tiempo. No combines paquetes que reemplazan las mismas fuentes Venus.

<a name="language-es-pr"></a>

## Solar 2 en español de Puerto Rico

Descarga la traducción de Solar 2 al español de Puerto Rico para leer los diálogos y seguir las misiones en español. También encontrarás traducidos los menús y los textos de la interfaz que se usan para identificar las opciones del juego. Esta edición está pensada para quienes prefieren la variante puertorriqueña del español.

Para instalarla en Windows, extrae el paquete y combina la carpeta Content con la de Solar 2. Luego añade el código es a la configuración y selecciona español en el juego. Guarda primero una copia de la configuración y de cualquier traducción que use es. La edición de México comparte ese código, por lo que solo puedes tener una variante activa a la vez.

**Versión preliminar — Verificación en el juego pendiente · v002 · `es`**

- [Descargar traducción](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Espanol-Puerto-Rico-v002.zip)
- [Guía de instalación](languages/es-PR/README.md)

¿Hablas español de Puerto Rico e inglés, o puedes probar el paquete en el juego? Ayúdanos a mejorar la traducción: [sugiere una corrección](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [revisa las traducciones](languages/es-PR/TRANSLATIONS.csv).


Para instalar varios idiomas compatibles, añade sus códigos a la entrada AvailableLanguages existente, separados por comas (por ejemplo, AvailableLanguages=en, fr, de, es). Conserva en y los demás códigos que todavía utilizas; no crees una segunda entrada. Las variantes con el mismo código sustituyen el mismo archivo de traducción, por lo que no se pueden instalar simultáneamente. No combines paquetes que sustituyen las mismas fuentes Venus.

<a name="language-tl"></a>

## Solar 2 sa Tagalog

Sa Tagalog na patch ng Solar 2, mababasa mo sa Tagalog ang mga menu, paglalarawan ng mga misyon, diyalogo, at iba pang bahagi ng interface. Idinaragdag ng Rosetta pack ang Tagalog sa mga wikang mapipili sa laro. Ginagamit nito ang orihinal na mga font ng Solar 2, kaya hindi kailangang palitan ang mga iyon. Para sa sinuring build ng laro sa Windows ang gabay na ito.

Hanapin ang Tagalog pack sa listahan ng mga release at i-download ang ZIP. Bago mag-install, isara ang laro at magtabi ng backup ng config.txt at ng dating strung.tl.txt kung mayroon. Pagkatapos i-extract ang ZIP, pagsamahin ang Content folder nito at ang Content folder sa tabi ng Solar2.exe. Idagdag ang tl sa AvailableLanguages at piliin ang Tagalog sa Settings. Hindi pa nasusuri ang ayos ng teksto habang tumatakbo ang laro.

**Preview — hinihintay ang pagsusuri sa laro · v002 · `tl`**

- [I-download ang Tagalog patch](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Tagalog-v002.zip)
- [Gabay sa pag-install](languages/tl/README.md)

Mahusay ka ba sa Tagalog at English, o maaari mong subukan ang pack sa laro? Tumulong sa pagpapahusay ng salin: [magmungkahi ng pagwawasto](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [suriin ang salin](languages/tl/TRANSLATIONS.csv).


Kung maraming language pack ang naka-install, idagdag ang mga code sa kasalukuyang linya ng AvailableLanguages, na pinaghihiwalay ng kuwit, halimbawa AvailableLanguages=en, fr, de, tl (kung naka-install na rin ang French at German). Panatilihin ang en at iba pang naka-install na code. Ang mga pack na may parehong code ay gumagamit ng iisang language file; maaari ring mapalitan ng iba't ibang custom-font pack ang parehong apat na Venus font file. Huwag pagsamahin ang mga custom-font pack na hindi pa nasusuri ang compatibility; ibalik muna ang orihinal na mga font bago magpalit.

<a name="language-zh-hans"></a>

## Solar 2 简体中文

Solar 2 简体中文补丁为游戏菜单、任务说明、对话和界面文字提供简体中文译文。Rosetta 语言包基于用户提供的社区中文译稿。此包目前仍属实验性预览，已通过数据和字体图集检查，但游戏内排版、不同显卡上的表现和母语审校仍需验证。请先确认适用的 Windows 构建版本，再决定是否安装。

在项目的发行列表中找到简体中文包，下载 ZIP 并阅读 INSTALL.txt。安装前请备份 config.txt、已有的中文语言文件和游戏原始字体。解压后，将 Content 合并到 Solar2.exe 所在目录，再在 AvailableLanguages 中加入 zh。启动游戏后可在设置中选择中文；如设置未生效，可退出游戏后修改配置。此包会替换四个字体文件，切换其他字体补丁前请先恢复原字体。

**实验性预览版，等待游戏内验证 · v003 · `zh`**

- [下载简体中文补丁](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Jianti-Zhongwen-v003.zip)
- [安装指南](languages/zh-Hans/README.md)

熟悉中文和英语，或愿意在游戏中测试语言包？欢迎帮助我们改进译文： [提出修正建议](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [审校译文](languages/zh-Hans/TRANSLATIONS.csv).

如果安装了多个语言包，请在现有的 AvailableLanguages 设置行中用英文逗号分隔语言代码，例如 AvailableLanguages=en, fr, de, zh（前提是法语、德语也已安装）。保留 en 和其他已安装的语言代码。简体中文与繁体中文（台湾）共用 zh 及 strung.zh.txt，因此一次只能安装一种中文版本。不同的自定义字体包会覆盖相同的四个 Venus 字体文件；请勿混用未经兼容性验证的字体包，切换前先恢复原始字体。

<a name="language-am"></a>

## Solar 2 — አማርኛ

የSolar 2 የአማርኛ ትርጉም የጨዋታውን ምናሌዎች፣ ቅንብሮች፣ መመሪያዎችና የተልዕኮ ጽሑፎች በአማርኛ ለመጫወት የሚያስችል የማኅበረሰብ የቋንቋ ጥቅል ነው። አዲስ ጨዋታ ሳይሆን አስቀድሞ ለተጫነ Solar 2 የሚሆን የሙከራ ትርጉም ሲሆን ለግዕዝ ፊደላት የሚያስፈልጉ የተሻሻሉ የፊደል ፋይሎችን ይዟል።

**አማርኛ · v001 · `am`**

- [Solar2-Amarigna-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Amarigna-v001.zip)
- [አማርኛ — README](languages/am/README.md) · [INSTALL.txt](languages/am/INSTALL.txt)

አማርኛን እንደ አፍ መፍቻ ቋንቋ የሚናገሩ እና አማርኛና እንግሊዝኛን የሚያውቁ ሰዎች ትርጉሙን እንዲያሻሽሉ እንጋብዛለን። የፕሮግራም እውቀት አያስፈልግም፤ በGitHub ላይ ስህተቶችን፣ የተሻሉ አገላለጾችን ወይም የማሳያ ችግሮችን ማሳወቅ ይችላሉ። [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/am/TRANSLATIONS.csv).

<a name="language-be"></a>

## Solar 2 — Беларуская

Беларускі пераклад Solar 2 дазваляе гуляць з беларускімі назвамі меню, параметрамі, інструкцыямі і тэкстамі місій. Гэта папярэдняя версія неафіцыйнай лакалізацыі ад супольнасці для ўжо ўсталяванай гульні; арыгінальныя файлы шрыфтоў не замяняюцца.

**Беларуская · v001 · `be`**

- [Solar2-Belaruskaja-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Belaruskaja-v001.zip)
- [Беларуская — README](languages/be/README.md) · [INSTALL.txt](languages/be/INSTALL.txt)

Запрашаем носьбітаў беларускай мовы і ўсіх, хто добра валодае беларускай і англійскай, дапамагаць удакладняць пераклад і гульнявую тэрміналогію. Праграмаванне не абавязковае: на GitHub можна прапанаваць выпраўленні, паведаміць аб праблеме з тэкстам або даслаць вынікі праверкі ў гульні. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/be/TRANSLATIONS.csv).

<a name="language-cs"></a>

## Solar 2 — Čeština

Čeština do Solar 2 je komunitní překlad herních nabídek, nastavení, pokynů a textů misí. Tento neoficiální český jazykový balíček je předběžně vydaná lokalizace pro již nainstalovanou hru Solar 2. Používá původní herní písma.

**Čeština · v001 · `cs`**

- [Solar2-Cestina-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Cestina-v001.zip)
- [Čeština — README](languages/cs/README.md) · [INSTALL.txt](languages/cs/INSTALL.txt)

Uvítáme rodilé mluvčí češtiny i dobrovolníky, kteří dobře ovládají češtinu a angličtinu. Bez znalosti programování můžete na GitHubu navrhovat přesnější překlady, opravovat terminologii nebo hlásit problémy s vykreslováním textu přímo ve hře. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/cs/TRANSLATIONS.csv).

<a name="language-nl"></a>

## Solar 2 — Nederlands

Met deze Nederlandse vertaling van Solar 2 speel je met Nederlandstalige menu's, instellingen, aanwijzingen en missieteksten. Het betreft een onofficieel taalpakket van de gemeenschap, als voorlopige uitgave voor een bestaande installatie van Solar 2. De oorspronkelijke lettertypen blijven behouden.

**Nederlands · v001 · `nl`**

- [Solar2-Nederlands-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Nederlands-v001.zip)
- [Nederlands — README](languages/nl/README.md) · [INSTALL.txt](languages/nl/INSTALL.txt)

Nederlandstalige moedertaalsprekers en mensen die zowel Nederlands als Engels goed beheersen zijn welkom om mee te helpen. Je hoeft niet te kunnen programmeren: meld vertaalfouten, stel natuurlijkere formuleringen voor of deel problemen met de tekstweergave op GitHub. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/nl/TRANSLATIONS.csv).

<a name="language-fr"></a>

## Solar 2 — Français

Cette traduction française de Solar 2 permet de jouer avec des menus, paramètres, consignes et textes de missions en français. Il s’agit d’un patch de traduction communautaire non officiel, proposé en version préliminaire pour une installation existante de Solar 2, sans remplacement des polices d’origine.

**Français · v001 · `fr`**

- [Solar2-Francais-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Francais-v001.zip)
- [Français — README](languages/fr/README.md) · [INSTALL.txt](languages/fr/INSTALL.txt)

Nous invitons les francophones de langue maternelle et les bénévoles maîtrisant à la fois le français et l’anglais à participer. Nul besoin de savoir programmer : proposez des corrections, améliorez la terminologie du jeu ou signalez des problèmes d’affichage sur GitHub. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/fr/TRANSLATIONS.csv).

<a name="language-de"></a>

## Solar 2 — Deutsch

Die deutsche Übersetzung für Solar 2 bringt deutschsprachige Menüs, Einstellungen, Anweisungen und Missionstexte in das Spiel. Dieses inoffizielle Sprachpaket ist eine Community-Vorschau für eine vorhandene Solar-2-Installation; die ursprünglichen Schriftdateien werden nicht ersetzt.

**Deutsch · v001 · `de`**

- [Solar2-Deutsch-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Deutsch-v001.zip)
- [Deutsch — README](languages/de/README.md) · [INSTALL.txt](languages/de/INSTALL.txt)

Deutschsprachige Muttersprachler und Freiwillige mit guten Deutsch- und Englischkenntnissen sind herzlich eingeladen, die Übersetzung zu verbessern. Programmierkenntnisse sind nicht erforderlich: Auf GitHub können Übersetzungsfehler, bessere Formulierungen oder Darstellungsprobleme gemeldet werden. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/de/TRANSLATIONS.csv).

<a name="language-gu"></a>

## Solar 2 — ગુજરાતી

Solar 2 માટેનું ગુજરાતી ભાષાંતર રમતનાં મેનૂ, સેટિંગ્સ, સૂચનાઓ અને મિશનનાં લખાણને ગુજરાતીમાં ઉપલબ્ધ કરાવે છે. આ સમુદાય દ્વારા બનાવેલું બિનસત્તાવાર પ્રારંભિક ભાષા પેક છે, જે પહેલેથી ઇન્સ્ટોલ કરેલી Solar 2 માટે છે. ગુજરાતી લિપિના યોગ્ય પ્રદર્શન માટે તેમાં ખાસ ફોન્ટ ફાઇલો છે.

**ગુજરાતી · v001 · `gu`**

- [Solar2-Gujarati-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Gujarati-v001.zip)
- [ગુજરાતી — README](languages/gu/README.md) · [INSTALL.txt](languages/gu/INSTALL.txt)

ગુજરાતી માતૃભાષા ધરાવતા અને ગુજરાતી તથા અંગ્રેજી બંને સારી રીતે જાણતા સ્વયંસેવકોને અનુવાદ સુધારવા આમંત્રણ છે. પ્રોગ્રામિંગ આવડવું જરૂરી નથી. GitHub પર અનુવાદમાં ભૂલો, વધુ સ્વાભાવિક શબ્દપ્રયોગો અથવા રમતમાં દેખાતી લખાણની સમસ્યાઓ જણાવી શકો છો. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/gu/TRANSLATIONS.csv).

<a name="language-ha"></a>

## Solar 2 — Hausa

Fassarar Solar 2 zuwa Hausa tana kawo rubutun menu, saituna, umarnin wasa da na ayyukan da ake yi a wasan zuwa harshen Hausa. Wannan fakitin harshe na al'umma ne, ba na hukuma ba, kuma sigar gwaji ce ga masu Solar 2 da aka riga aka girka. Ba ya sauya fayilolin rubutun asali.

**Hausa · v001 · `ha`**

- [Solar2-Hausa-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Hausa-v001.zip)
- [Hausa — README](languages/ha/README.md) · [INSTALL.txt](languages/ha/INSTALL.txt)

Muna maraba da masu harshen Hausa na asali da masu iya Hausa da Turanci sosai domin su taimaka wajen gyara fassarar. Ba sai ka iya shirye-shiryen kwamfuta ba. Za ka iya ba da rahoton kuskure, ba da shawarar kalmomi masu kyau ko nuna matsalar yadda rubutu yake bayyana a wasa a GitHub. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/ha/TRANSLATIONS.csv).

<a name="language-hi"></a>

## Solar 2 — हिन्दी

Solar 2 का यह हिन्दी अनुवाद गेम के मेनू, सेटिंग्स, निर्देश और मिशन के पाठ हिन्दी में उपलब्ध कराता है। यह पहले से स्थापित Solar 2 के लिए समुदाय द्वारा बनाया गया अनौपचारिक प्रारंभिक भाषा पैक है। देवनागरी में जुड़े अक्षरों और शब्दों को दिखाने के लिए इसमें विशेष फ़ॉन्ट फ़ाइलें शामिल हैं।

**हिन्दी · v001 · `hi`**

- [Solar2-Hindi-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Hindi-v001.zip)
- [हिन्दी — README](languages/hi/README.md) · [INSTALL.txt](languages/hi/INSTALL.txt)

हिन्दी मातृभाषा वाले खिलाड़ियों और हिन्दी व अंग्रेज़ी दोनों अच्छी तरह जानने वाले स्वयंसेवकों का स्वागत है। प्रोग्रामिंग जानना ज़रूरी नहीं है। GitHub पर गलत अनुवाद, अधिक सहज शब्दावली और गेम में पाठ के प्रदर्शन की समस्याएँ बताकर योगदान दे सकते हैं। [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/hi/TRANSLATIONS.csv).

<a name="language-hu"></a>

## Solar 2 — Magyar

A Solar 2 magyar nyelvi csomagja magyarul teszi elérhetővé az űrbeli kaland játékbeli menüinek, küldetéseinek, tárgyainak és felületi szövegeinek fordítását. A Cosmic Rosetta magyarítása közösségi, nem hivatalos előzetes kiadás; meglévő Solar 2-példányhoz készült. A játékélmény során észlelt nyelvi vagy megjelenítési hibák javításában a játékosok is részt vehetnek.

**Magyar · v001 · `hu`**

- [Solar2-Magyar-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Magyar-v001.zip)
- [Magyar — README](languages/hu/README.md) · [INSTALL.txt](languages/hu/INSTALL.txt)

Magyar anyanyelvű játékosokat és magyarul, illetve angolul beszélő önkénteseket várunk a fordítás, a küldetésnevek és a játékkifejezések pontosítására. Javaslatot vagy képernyőképes hibajelentést a GitHub Issues felületén küldhetsz; a szerkeszthető fordításhoz pull requesttel is hozzájárulhatsz. Programozási ismeret nem szükséges. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/hu/TRANSLATIONS.csv).

<a name="language-id"></a>

## Solar 2 — Bahasa Indonesia

Paket bahasa Indonesia untuk Solar 2 menyediakan terjemahan komunitas untuk menu, misi, nama objek, dan teks antarmuka dalam permainan eksplorasi antariksa ini. Terjemahan Cosmic Rosetta ini merupakan rilis pratinjau tidak resmi untuk salinan Solar 2 yang sudah dimiliki. Unduhan dan petunjuk pemasangan tersedia agar pemain Indonesia dapat menikmati permainan dan membantu menyempurnakan terjemahannya.

**Bahasa Indonesia · v001 · `id`**

- [Solar2-Bahasa-Indonesia-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Bahasa-Indonesia-v001.zip)
- [Bahasa Indonesia — README](languages/id/README.md) · [INSTALL.txt](languages/id/INSTALL.txt)

Kami mengundang penutur asli bahasa Indonesia serta sukarelawan yang menguasai bahasa Indonesia dan Inggris untuk meninjau terjemahan, istilah permainan, dan teks misi. Laporkan kesalahan melalui GitHub Issues, lampirkan tangkapan layar bila memungkinkan, atau ajukan perubahan pada sumber terjemahan melalui pull request. Tidak diperlukan pengalaman pemrograman. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/id/TRANSLATIONS.csv).

<a name="language-fa-ir"></a>

## Solar 2 — فارسی (ایران)

بستهٔ زبان فارسی Solar 2 برای بازیکنان فارسی‌زبان ایران، ترجمهٔ منوها، مأموریت‌ها، نام اشیا و متن رابط کاربری این بازی فضایی را ارائه می‌کند. فارسی‌ساز Cosmic Rosetta یک پیش‌نمایش غیررسمی و جامعه‌محور برای نسخهٔ موجود بازی است و برای نمایش فارسی از قلم‌های سفارشی استفاده می‌کند. نمایش راست‌به‌چپ همچنان آزمایشی است و ممکن است در بعضی متن‌های ترکیبی یا بلند با مشکل روبه‌رو شود.

**فارسی (ایران) · v001 · `fa`**

- [Solar2-Farsi-Iran-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Farsi-Iran-v001.zip)
- [فارسی (ایران) — README](languages/fa-IR/README.md) · [INSTALL.txt](languages/fa-IR/INSTALL.txt)

از فارسی‌زبانان و داوطلبان مسلط به فارسی و انگلیسی برای بازبینی معنی، اصطلاحات بازی و طبیعی بودن ترجمه دعوت می‌کنیم. می‌توانید پیشنهادها یا خطاهای نمایشی را در بخش GitHub Issues همراه با تصویر گزارش کنید و برای اصلاح متن قابل ویرایش pull request بفرستید. نیازی به دانش برنامه‌نویسی نیست. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/fa-IR/TRANSLATIONS.csv).

<a name="language-it"></a>

## Solar 2 — Italiano

La traduzione italiana di Solar 2 comprende i testi dei menu, delle missioni, degli oggetti e dell'interfaccia di questo gioco di esplorazione spaziale. Il pacchetto italiano di Cosmic Rosetta è un'anteprima non ufficiale creata dalla comunità per chi possiede già Solar 2. Puoi scaricare la localizzazione, consultare la guida di installazione e contribuire a migliorare il testo del gioco.

**Italiano · v001 · `it`**

- [Solar2-Italiano-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Italiano-v001.zip)
- [Italiano — README](languages/it/README.md) · [INSTALL.txt](languages/it/INSTALL.txt)

Invitiamo i madrelingua italiani e i volontari bilingui italiano-inglese a controllare la naturalezza e l'accuratezza della traduzione, i termini di gioco e le istruzioni delle missioni. Segnala gli errori tramite GitHub Issues, anche con schermate, oppure proponi correzioni con una pull request. Non serve saper programmare. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/it/TRANSLATIONS.csv).

<a name="language-ja"></a>

## Solar 2 — 日本語

Solar 2 日本語化パッチは、宇宙を舞台としたゲーム Solar 2 のメニュー、ミッション、天体やオブジェクトの名称、インターフェースなどを日本語で楽しむためのコミュニティ翻訳です。Cosmic Rosetta の非公式プレビュー版で、すでに Solar 2 をお持ちの方向けです。日本語表示用フォントを含みますが、一部の画面では文字の欠けやレイアウトの問題が残る可能性があります。

**日本語 · v001 · `ja`**

- [Solar2-Nihongo-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Nihongo-v001.zip)
- [日本語 — README](languages/ja/README.md) · [INSTALL.txt](languages/ja/INSTALL.txt)

日本語を母語とする方や、日本語と英語の両方に詳しい方を歓迎します。訳文の自然さ、意味の正確さ、ゲーム内用語、ミッションの説明をぜひ確認してください。誤訳や表示の問題は GitHub Issues でスクリーンショットなどを添えて報告できます。翻訳ファイルへの修正提案（pull request）も歓迎します。プログラミングの知識は不要です。 [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/ja/TRANSLATIONS.csv).

<a name="language-kk"></a>

## Solar 2 — Қазақша

Solar 2 ойынының қазақша тілдік жинағы мәзірлерді, тапсырмаларды, нысандардың атауларын және ойын интерфейсінің мәтіндерін қазақ тіліне аударуға арналған. Cosmic Rosetta жобасының бұл бейресми, қауымдастық әзірлеген алдын ала нұсқасы бұрыннан бар Solar 2 ойынына орнатылады. Қазақша ойнағысы келетін ойыншылар жинақты жүктеп, аударманы жақсартуға үлес қоса алады.

**Қазақша · v001 · `kk`**

- [Solar2-Qazaqsha-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Qazaqsha-v001.zip)
- [Қазақша — README](languages/kk/README.md) · [INSTALL.txt](languages/kk/INSTALL.txt)

Қазақ тілін ана тілі ретінде білетін ойыншыларды және қазақша әрі ағылшынша сөйлейтін еріктілерді аударманың дәлдігін, табиғи тілін, ойын терминдері мен тапсырма мәтіндерін тексеруге шақырамыз. Қателерді GitHub Issues бөлімінде, мүмкін болса суретпен бірге хабарлаңыз, немесе аудармаға түзету ұсыныңыз (pull request). Бағдарламалау тәжірибесі қажет емес. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/kk/TRANSLATIONS.csv).

<a name="language-ko"></a>

## Solar 2 — 한국어

Solar 2 한국어 패치는 우주 탐험 게임 Solar 2의 메뉴, 임무, 천체와 물체 이름, 인터페이스 등 게임 내 텍스트를 한국어로 즐길 수 있도록 만든 커뮤니티 번역입니다. Cosmic Rosetta의 비공식 미리보기 버전으로, 이미 Solar 2를 보유한 플레이어를 위한 패치입니다. 한글 표시용 글꼴도 포함되어 있으며 일부 화면의 글자 잘림이나 표시 문제는 추가 검토가 필요할 수 있습니다.

**한국어 · v001 · `ko`**

- [Solar2-Hangugeo-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Hangugeo-v001.zip)
- [한국어 — README](languages/ko/README.md) · [INSTALL.txt](languages/ko/INSTALL.txt)

한국어 원어민과 한국어·영어에 능통한 자원봉사자들의 참여를 환영합니다. 게임 용어, 임무 설명, 번역의 의미와 자연스러움을 검토해 주세요. GitHub Issues에 오류 설명과 화면 캡처를 올리거나, 편집 가능한 번역 파일에 pull request로 수정안을 제안할 수 있습니다. 프로그래밍 경험은 필요하지 않습니다. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/ko/TRANSLATIONS.csv).

<a name="language-ms"></a>

## Solar 2 — Bahasa Melayu

Pek bahasa Melayu untuk Solar 2 menyediakan terjemahan komuniti bagi menu, misi, nama objek dan teks antara muka permainan penerokaan angkasa ini. Terjemahan Cosmic Rosetta ialah keluaran pratonton tidak rasmi untuk pemain yang sudah memiliki Solar 2. Pemain bahasa Melayu boleh memuat turun pek ini, mengikuti panduan pemasangan dan menyumbang cadangan bagi menambah baik terjemahan permainan.

**Bahasa Melayu · v001 · `ms`**

- [Solar2-Bahasa-Melayu-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Bahasa-Melayu-v001.zip)
- [Bahasa Melayu — README](languages/ms/README.md) · [INSTALL.txt](languages/ms/INSTALL.txt)

Kami mengalu-alukan penutur asli bahasa Melayu dan sukarelawan yang fasih berbahasa Melayu serta Inggeris untuk menyemak ketepatan, kelancaran terjemahan, istilah permainan dan arahan misi. Laporkan masalah melalui GitHub Issues dengan tangkap layar jika boleh, atau cadangkan pembetulan kepada sumber terjemahan melalui pull request. Pengalaman pengaturcaraan tidak diperlukan. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/ms/TRANSLATIONS.csv).

<a name="language-pl"></a>

## Solar 2 — Polski

Polskie tłumaczenie Solar 2 pozwala korzystać z polskich tekstów menu, misji, nazw obiektów i interfejsu w tej grze o eksploracji kosmosu. Spolszczenie Cosmic Rosetta to nieoficjalna wersja przedpremierowa przygotowana przez społeczność dla osób posiadających już Solar 2. Gracze mogą pobrać pakiet językowy, skorzystać z instrukcji instalacji i pomóc w poprawianiu przekładu.

**Polski · v001 · `pl`**

- [Solar2-Polski-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Polski-v001.zip)
- [Polski — README](languages/pl/README.md) · [INSTALL.txt](languages/pl/INSTALL.txt)

Zapraszamy rodzimych użytkowników języka polskiego oraz wolontariuszy znających polski i angielski do sprawdzania poprawności i naturalności tłumaczenia, terminologii gry oraz opisów misji. Zgłaszaj błędy przez GitHub Issues, w miarę możliwości ze zrzutem ekranu, lub proponuj poprawki w plikach tłumaczenia za pomocą pull request. Nie trzeba umieć programować. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/pl/TRANSLATIONS.csv).

<a name="language-ro"></a>

## Solar 2 — Română

Pachetul de traducere Solar 2 în limba română oferă meniuri, mesaje de joc, instrucțiuni pentru misiuni și alte texte localizate. Este o versiune preliminară realizată de comunitate, destinată jucătorilor care au deja jocul Solar 2 și doresc să-l joace în română.

**Română · v001 · `ro`**

- [Solar2-Romana-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Romana-v001.zip)
- [Română — README](languages/ro/README.md) · [INSTALL.txt](languages/ro/INSTALL.txt)

Vorbitorii nativi de română și cei care cunosc și engleza sunt invitați să contribuie prin GitHub: propuneți corecturi, verificați sensul traducerilor și semnalați textele neclare, caracterele lipsă ori problemele de afișare. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/ro/TRANSLATIONS.csv).

<a name="language-sw"></a>

## Solar 2 — Kiswahili

Pakiti hii ya tafsiri ya Solar 2 kwa Kiswahili inaleta maandishi ya menyu, maelekezo ya misheni, ujumbe na maandishi mengine ya mchezo kwa Kiswahili. Ni toleo la awali la jamii kwa wachezaji ambao tayari wana Solar 2 na wangependa kuicheza kwa Kiswahili.

**Kiswahili · v001 · `sw`**

- [Solar2-Kiswahili-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Kiswahili-v001.zip)
- [Kiswahili — README](languages/sw/README.md) · [INSTALL.txt](languages/sw/INSTALL.txt)

Tunawaalika wazungumzaji asilia wa Kiswahili na wanaojua Kiswahili pamoja na Kiingereza kuchangia kwenye GitHub: pendekeza marekebisho ya tafsiri, uhakiki maana, na ripoti herufi zinazokosekana au maandishi yasiyoonekana vizuri. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/sw/TRANSLATIONS.csv).

<a name="language-zh-hant-tw"></a>

## Solar 2 — 繁體中文（臺灣）

Solar 2 繁體中文（臺灣）語言包提供遊戲選單、操作提示、任務說明與其他遊戲文字的繁體中文翻譯。這是 Cosmic Rosetta 社群製作的非官方預覽版本，讓已擁有 Solar 2 的玩家能以繁體中文體驗遊戲。

**繁體中文（臺灣） · v001 · `zh`**

- [Solar2-Fanti-Zhongwen-Taiwan-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Fanti-Zhongwen-Taiwan-v001.zip)
- [繁體中文（臺灣） — README](languages/zh-Hant-TW/README.md) · [INSTALL.txt](languages/zh-Hant-TW/INSTALL.txt)

歡迎繁體中文母語玩家，以及熟悉中文與英文的雙語玩家透過 GitHub 貢獻翻譯、核對原文、提出用語修正，或回報缺字、文字截斷與顯示問題。 [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/zh-Hant-TW/TRANSLATIONS.csv).

<a name="language-tr"></a>

## Solar 2 — Türkçe

Solar 2 Türkçe dil yaması, oyunun menülerini, görev talimatlarını, uyarılarını ve diğer metinlerini Türkçeye çevirir. Cosmic Rosetta topluluğunun hazırladığı bu gayriresmî önizleme, Solar 2 oyununa zaten sahip olan oyuncular içindir.

**Türkçe · v001 · `tr`**

- [Solar2-Turkce-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Turkce-v001.zip)
- [Türkçe — README](languages/tr/README.md) · [INSTALL.txt](languages/tr/INSTALL.txt)

Ana dili Türkçe olanları ve İngilizce ile Türkçeyi bilen gönüllüleri GitHub üzerinden katkıda bulunmaya davet ediyoruz; çeviri önerileri, anlam denetimi ve eksik karakter ya da taşan metin bildirimleri değerlidir. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/tr/TRANSLATIONS.csv).

<a name="language-uk"></a>

## Solar 2 — Українська

Українська локалізація Solar 2 перекладає меню, ігрові повідомлення, завдання та інші тексти гри українською мовою. Це неофіційна попередня версія перекладу від спільноти Cosmic Rosetta для тих, хто вже має Solar 2 і хоче грати українською.

**Українська · v001 · `uk`**

- [Solar2-Ukrainska-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Ukrainska-v001.zip)
- [Українська — README](languages/uk/README.md) · [INSTALL.txt](languages/uk/INSTALL.txt)

Запрошуємо носіїв української мови та волонтерів, які володіють українською й англійською, долучитися на GitHub: пропонуйте виправлення, перевіряйте відповідність перекладу оригіналу та повідомляйте про відсутні символи, обрізаний текст і проблеми відображення. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/uk/TRANSLATIONS.csv).

<a name="language-ur"></a>

## Solar 2 — اردو

Solar 2 کے لیے یہ اردو زبان کا پیک کھیل کے مینو، مشن کی ہدایات، پیغامات اور دیگر متون کا اردو ترجمہ فراہم کرتا ہے۔ Cosmic Rosetta کمیونٹی کا یہ غیر سرکاری ابتدائی ورژن ان کھلاڑیوں کے لیے ہے جن کے پاس پہلے سے Solar 2 موجود ہے۔

**اردو · v001 · `ur`**

- [Solar2-Urdu-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Urdu-v001.zip)
- [اردو — README](languages/ur/README.md) · [INSTALL.txt](languages/ur/INSTALL.txt)

اردو مادری زبان رکھنے والے افراد اور اردو و انگریزی دونوں جاننے والے رضاکار GitHub پر ترجمے کی اصلاح، اصل متن سے موازنے اور حروف، متن کی سمت یا نمائش کے مسائل کی نشاندہی میں مدد کر سکتے ہیں۔ [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/ur/TRANSLATIONS.csv).

<a name="language-uz"></a>

## Solar 2 — Oʻzbekcha

Solar 2 uchun o‘zbekcha til paketi o‘yin menyulari, topshiriq ko‘rsatmalari, xabarlar va boshqa o‘yin matnlarining o‘zbek tilidagi tarjimasini taqdim etadi. Bu Solar 2 o‘yiniga ega bo‘lgan o‘yinchilar uchun Cosmic Rosetta hamjamiyati tayyorlagan norasmiy dastlabki versiyadir.

**Oʻzbekcha · v001 · `uz`**

- [Solar2-Ozbekcha-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Ozbekcha-v001.zip)
- [Oʻzbekcha — README](languages/uz/README.md) · [INSTALL.txt](languages/uz/INSTALL.txt)

O‘zbek tilida so‘zlashuvchilar hamda o‘zbek va ingliz tillarini biladigan ko‘ngillilarni GitHub orqali hissa qo‘shishga taklif qilamiz: tarjimalarni tuzatish, ma’nosini tekshirish va yo‘qolgan belgilar yoki matnning noto‘g‘ri aks etishi haqida xabar berish mumkin. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/uz/TRANSLATIONS.csv).

<a name="language-vi"></a>

## Solar 2 — Tiếng Việt

Bản Việt hóa Solar 2 của Cosmic Rosetta cung cấp bản dịch tiếng Việt cho menu, hướng dẫn nhiệm vụ, thông báo và các nội dung văn bản khác trong trò chơi. Đây là bản xem trước không chính thức do cộng đồng thực hiện dành cho người chơi đã sở hữu Solar 2 và muốn trải nghiệm trò chơi bằng tiếng Việt.

**Tiếng Việt · v001 · `vi`**

- [Solar2-Tieng-Viet-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Tieng-Viet-v001.zip)
- [Tiếng Việt — README](languages/vi/README.md) · [INSTALL.txt](languages/vi/INSTALL.txt)

Chúng tôi mời người bản ngữ tiếng Việt và các tình nguyện viên biết cả tiếng Anh lẫn tiếng Việt đóng góp qua GitHub: góp ý bản dịch, đối chiếu nguyên văn và báo lỗi thiếu ký tự, văn bản bị cắt hoặc hiển thị sai. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [TRANSLATIONS.csv](languages/vi/TRANSLATIONS.csv).

<a name="language-bg"></a>

## Solar 2 — Български

Българският езиков пакет за Solar 2 превежда менютата, настройките, инструкциите и текстовете на мисиите на български. Това е неофициална предварителна версия на общността за вече инсталирана игра; не заменя шрифтовете.

**Български · v001 · `bg`**

- [Solar2-Balgarski-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Balgarski-v001.zip)
- [Български — README](languages/bg/README.md) · [INSTALL.txt](languages/bg/INSTALL.txt) · [TRANSLATIONS.csv](languages/bg/TRANSLATIONS.csv)

Ако откриете грешка в превода, липсващ знак или отрязан текст, съобщете в GitHub версията на пакета, играта, операционната система и по възможност екранна снимка. Носителите на български и доброволците, които говорят английски и български, са добре дошли да помогнат; не са нужни умения за програмиране. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

<a name="language-da"></a>

## Solar 2 — Dansk

Den danske sprogpakke til Solar 2 oversætter menuer, indstillinger, instruktioner og missionstekster til dansk. Det er en uofficiel fællesskabsforhåndsversion til en eksisterende installation af spillet; de oprindelige skrifttyper udskiftes ikke.

**Dansk · v001 · `da`**

- [Solar2-Dansk-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Dansk-v001.zip)
- [Dansk — README](languages/da/README.md) · [INSTALL.txt](languages/da/INSTALL.txt) · [TRANSLATIONS.csv](languages/da/TRANSLATIONS.csv)

Rapportér oversættelsesfejl, manglende tegn og afskåret tekst på GitHub med pakkeversion, spilversion, operativsystem og gerne et skærmbillede. Personer med dansk som modersmål og frivillige, der kan både dansk og engelsk, er velkomne til at bidrage; programmeringserfaring er ikke nødvendig. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

<a name="language-fi"></a>

## Solar 2 — Suomi

Solar 2:n suomenkielinen kielipaketti kääntää pelin valikot, asetukset, ohjeet ja tehtävätekstit suomeksi. Kyseessä on epävirallinen yhteisön esiversio olemassa olevaan peliasennukseen; alkuperäiset fontit säilyvät.

**Suomi · v001 · `fi`**

- [Solar2-Suomi-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Suomi-v001.zip)
- [Suomi — README](languages/fi/README.md) · [INSTALL.txt](languages/fi/INSTALL.txt) · [TRANSLATIONS.csv](languages/fi/TRANSLATIONS.csv)

Ilmoita käännösvirheistä, puuttuvista merkeistä tai katkenneesta tekstistä GitHubissa. Kerro paketin versio, pelin versio ja käyttöjärjestelmä sekä liitä mahdollisuuksien mukaan kuvakaappaus. Suomea äidinkielenään puhuvat sekä suomea ja englantia osaavat vapaaehtoiset ovat tervetulleita mukaan; ohjelmointitaitoja ei tarvita. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

<a name="language-el"></a>

## Solar 2 — Ελληνικά

Το ελληνικό γλωσσικό πακέτο του Solar 2 μεταφράζει τα μενού, τις ρυθμίσεις, τις οδηγίες και τα κείμενα αποστολών στα ελληνικά. Πρόκειται για ανεπίσημη δοκιμαστική έκδοση της κοινότητας για ήδη εγκατεστημένο παιχνίδι· δεν αντικαθιστά τις αρχικές γραμματοσειρές.

**Ελληνικά · v001 · `el`**

- [Solar2-Ellinika-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Ellinika-v001.zip)
- [Ελληνικά — README](languages/el/README.md) · [INSTALL.txt](languages/el/INSTALL.txt) · [TRANSLATIONS.csv](languages/el/TRANSLATIONS.csv)

Αναφέρετε σφάλματα μετάφρασης, χαρακτήρες που λείπουν ή κείμενο που κόβεται στο GitHub, μαζί με την έκδοση του πακέτου, την έκδοση του παιχνιδιού, το λειτουργικό σύστημα και, αν είναι δυνατό, ένα στιγμιότυπο οθόνης. Φυσικοί ομιλητές των ελληνικών και εθελοντές που γνωρίζουν ελληνικά και αγγλικά μπορούν να συνεισφέρουν χωρίς γνώσεις προγραμματισμού. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

<a name="language-nb"></a>

## Solar 2 — Norsk bokmål

Språkpakken på norsk bokmål for Solar 2 oversetter menyer, innstillinger, instruksjoner og oppdragstekster til norsk. Dette er en uoffisiell forhåndsversjon fra fellesskapet for et allerede installert spill; pakken erstatter ikke de opprinnelige skrifttypene.

**Norsk bokmål · v001 · `nb`**

- [Solar2-Norsk-Bokmal-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Norsk-Bokmal-v001.zip)
- [Norsk bokmål — README](languages/nb/README.md) · [INSTALL.txt](languages/nb/INSTALL.txt) · [TRANSLATIONS.csv](languages/nb/TRANSLATIONS.csv)

Meld fra på GitHub om oversettelsesfeil, manglende tegn og avkortet tekst. Oppgi pakkeversjon, spillversjon og operativsystem, og legg gjerne ved et skjermbilde. Personer som har norsk som morsmål, og frivillige som behersker norsk og engelsk, er velkomne til å bidra; programmeringskunnskap er ikke nødvendig. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

<a name="language-pt-pt"></a>

## Solar 2 — Português europeu

O pacote de português europeu para Solar 2 traduz os menus, as definições, as instruções e os textos das missões para português de Portugal. Esta versão de pré-visualização não oficial da comunidade destina-se a uma instalação existente do jogo. Não substitui os tipos de letra originais e utiliza o código regional pt-PT, que requer o seletor regional experimental separado.

**Português europeu · v001 · `pt-PT`**

- [Solar2-Portugues-Portugal-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Portugues-Portugal-v001.zip)
- [Português europeu — README](languages/pt-PT/README.md) · [INSTALL.txt](languages/pt-PT/INSTALL.txt) · [TRANSLATIONS.csv](languages/pt-PT/TRANSLATIONS.csv)
- [Regional selector (required)](regional-selector/README.md)

Comunique no GitHub erros de tradução, caracteres em falta ou texto cortado, incluindo a versão do pacote, a versão do jogo, o sistema operativo e, se possível, uma captura de ecrã. Falantes nativos de português de Portugal e voluntários que dominem português e inglês são bem-vindos; não são necessários conhecimentos de programação. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

<a name="language-es-es"></a>

## Solar 2 — Español de España

El paquete de español de España para Solar 2 traduce los menús, los ajustes, las instrucciones y los textos de las misiones al castellano. Esta versión preliminar no oficial de la comunidad requiere una instalación existente del juego. Conserva las fuentes originales y utiliza el código regional es-ES, que depende del selector regional experimental independiente.

**Español de España · v001 · `es-ES`**

- [Solar2-Espanol-Espana-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Espanol-Espana-v001.zip)
- [Español de España — README](languages/es-ES/README.md) · [INSTALL.txt](languages/es-ES/INSTALL.txt) · [TRANSLATIONS.csv](languages/es-ES/TRANSLATIONS.csv)
- [Regional selector (required)](regional-selector/README.md)

Comunica en GitHub los errores de traducción, los caracteres que falten o el texto cortado. Indica la versión del paquete, la versión del juego, el sistema operativo y, si puedes, incluye una captura de pantalla. Se invita a hablantes nativos de español de España y a voluntarios bilingües en español e inglés a colaborar; no hace falta saber programar. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

<a name="language-sv"></a>

## Solar 2 — Svenska

Det svenska språkpaketet för Solar 2 översätter spelmenyer, inställningar, instruktioner och uppdragstexter till svenska. Detta är en inofficiell förhandsversion från spelgemenskapen för en befintlig spelinstallation; de ursprungliga typsnitten ersätts inte.

**Svenska · v001 · `sv`**

- [Solar2-Svenska-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Svenska-v001.zip)
- [Svenska — README](languages/sv/README.md) · [INSTALL.txt](languages/sv/INSTALL.txt) · [TRANSLATIONS.csv](languages/sv/TRANSLATIONS.csv)

Anmäl översättningsfel, saknade tecken eller avklippt text på GitHub med paketversion, spelversion, operativsystem och gärna en skärmbild. Svensktalande modersmålstalare och frivilliga som behärskar svenska och engelska är välkomna att bidra; programmeringskunskaper behövs inte. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

<a name="language-th"></a>

## Solar 2 — ภาษาไทย

แพ็กภาษาไทยสำหรับ Solar 2 แปลเมนู การตั้งค่า คำแนะนำ และข้อความภารกิจเป็นภาษาไทย เป็นรุ่นทดลองของชุมชนที่ไม่เป็นทางการสำหรับผู้ที่ติดตั้งเกม Solar 2 อยู่แล้ว แพ็กนี้ต้องเปลี่ยนไฟล์ฟอนต์ทั้งสี่ไฟล์เพื่อรองรับการแสดงผลภาษาไทย

**ภาษาไทย · v001 · `th`**

- [Solar2-Thai-v001.zip](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.4.0/Solar2-Thai-v001.zip)
- [ภาษาไทย — README](languages/th/README.md) · [INSTALL.txt](languages/th/INSTALL.txt) · [TRANSLATIONS.csv](languages/th/TRANSLATIONS.csv)

หากพบคำแปลผิด ตัวอักษรหาย หรือข้อความถูกตัด โปรดแจ้งบน GitHub โดยระบุรุ่นของแพ็ก รุ่นเกม ระบบปฏิบัติการ และแนบภาพหน้าจอถ้าทำได้ ยินดีต้อนรับผู้ใช้ภาษาไทยเป็นภาษาแม่และอาสาสมัครที่ใช้ภาษาไทยและภาษาอังกฤษได้มาช่วยแก้ไขคำแปล ไม่จำเป็นต้องมีความรู้ด้านการเขียนโปรแกรม. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)

## Installation and compatibility (English)

Every ZIP includes `INSTALL.txt` in the language of the pack and `INSTALL.en.txt` in English. The localized guides above contain the complete installation, uninstall and troubleshooting instructions. Close the game and back up your configuration, any existing same-code language file, and all four original Venus fonts before installing any font-replacing pack. An existing Windows installation is required; other platforms and builds are unverified.

The v0.3.0 packs retain their verified payloads. The nine v0.4.0 packs contain all 569 reference keys; eight preserve their language payloads and Norwegian fills one previously blank string. Portuguese and Spanish regional ZIPs contain translation text only; the experimental [regional selector](regional-selector/README.md) is maintained separately as repository source, not a ZIP asset. The owner has tested some installed languages successfully. Comprehensive in-game rendering, every language combination and native-speaker sign-off remain pending. The original nine packs retain their previous ZIPs and URLs.

- Separate compatible installed language codes with commas, for example `AvailableLanguages=en, fr, de`. Keep `en` and all other installed compatible codes; set `Language=en` (or the desired code) while the game is closed.
- Both Arabic variants use `ar`; Mexican and Puerto Rican Spanish use `es`; both Chinese variants use `zh`. Install only one variant per shared code. Spain (`es-ES`) and European Portuguese (`pt-PT`) require the separate experimental selector for supported Windows builds. Existing Brazilian Portuguese (`pt`) remains unchanged; see the selector documentation for optional regional configuration. Restoring original assemblies disables full regional selectors.
- Arabic Latin is an informal phonetic transliteration. Arabic script is experimental and may have wrapping or mixed-direction text problems.
- Bengali uses pre-rendered shaped word glyphs; dynamic text outside the prepared vocabulary is not verified. Allow approximately 152 MB for extraction.
- Thirteen font-replacing packs share the same four Venus font paths: Arabic script, Bengali, Simplified Chinese, Amharic, Gujarati, Hindi, Persian, Japanese, Korean, Traditional Chinese, Urdu, Vietnamese and Thai. Do not stack them. Restore the original fonts before switching; text-only packs may be affected by modified fonts.
- Simplified Chinese builds on the community Chinese translation supplied to the project. Attribution is preserved.

## Previous releases and feedback

For historical packages and their checksums, see [all releases](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases). The [language registry](language-registry.json) identifies the latest version, locale, game code and documentation path for each pack.

Please [open an issue](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues) with the package filename/version, game version, operating system, relevant screen or mission, steps to reproduce and a screenshot if possible.

Solar 2 and its original assets belong to their respective rights holders. This repository distributes community patches only; no rights to the base game are granted.

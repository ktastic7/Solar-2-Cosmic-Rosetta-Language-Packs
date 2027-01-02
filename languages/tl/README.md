# Solar 2 sa Tagalog

Sa Tagalog na patch ng Solar 2, mababasa mo sa Tagalog ang mga menu, paglalarawan ng mga misyon, diyalogo, at iba pang bahagi ng interface. Idinaragdag ng Rosetta pack ang Tagalog sa mga wikang mapipili sa laro. Ginagamit nito ang orihinal na mga font ng Solar 2, kaya hindi kailangang palitan ang mga iyon. Para sa sinuring build ng laro sa Windows ang gabay na ito.

Hanapin ang Tagalog pack sa listahan ng mga release at i-download ang ZIP. Bago mag-install, isara ang laro at magtabi ng backup ng config.txt at ng dating strung.tl.txt kung mayroon. Pagkatapos i-extract ang ZIP, pagsamahin ang Content folder nito at ang Content folder sa tabi ng Solar2.exe. Idagdag ang tl sa AvailableLanguages at piliin ang Tagalog sa Settings. Hindi pa nasusuri ang ayos ng teksto habang tumatakbo ang laro.

**Preview — hinihintay ang pagsusuri sa laro · v002 · `tl`**

- [![I-download ang Tagalog patch — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.2.0/Solar2-Tagalog-v002.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Tagalog-v002.zip)
- [Lahat ng wika](../../README.md#language-tl)

## Tumulong sa pagpapahusay ng salin

Inaanyayahan namin ang mga katutubong nagsasalita ng Tagalog, lalo na ang mahusay din sa English, na suriin ang kawastuhan at natural na daloy ng salin. Makakatulong din ang mga manlalaro sa pagsubok ng pack, pag-uulat ng problema sa pagpapakita ng teksto, o pagmumungkahi ng bagong wika. Hindi kailangang marunong mag-program; kung gusto mo, maaari mong hilinging maisama sa credits ang iyong pampublikong username.

Sa translation file, ihambing ang English na teksto sa kasalukuyang salin sa Tagalog. Para direktang magmungkahi ng pagbabago sa pamamagitan ng pull request, i-edit lamang ang column na translation at panatilihin ang mga key, English na teksto, espesyal na marker at line break. Kung hindi ka pamilyar sa GitHub, sapat nang magbukas ng issue na naglalaman ng mungkahi mo.

- [Tingnan at i-edit ang translation file](TRANSLATIONS.csv)
- [Magmungkahi ng pagwawasto](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)
- [Magpadala ng ulat ng pagsubok sa laro](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=language-pack-testing.md)
- [Gabay sa pag-aambag (English)](../../CONTRIBUTING.md)

## Pag-install ng Tagalog patch

Solar 2 — Tagalog Rosetta patch v002

Para lamang sa sinuring build ng Windows ang gabay na ito. Pumasa sa mga pagsusuri ang text loader at saklaw ng orihinal na mga font. Hindi pa nasusubukan ang pag-render at layout sa mismong laro, ang paggana sa iba't ibang GPU, o ang pagsusuri ng mga katutubong nagsasalita.

1. Isara ang laro. Hanapin ang config.txt sa Documents\My Games\Solar2. Maaaring nasa ibang lokasyon ang Documents kung inilipat o ni-redirect ito, halimbawa sa OneDrive.
2. Gumawa ng backup ng config.txt. Sa folder na may Solar2.exe, tingnan kung mayroon nang Content\Languages\strung.tl.txt. Kung mayroon, i-backup ito bago palitan.
3. I-extract ang ZIP at pagsamahin ang Content folder mula sa archive at ang Content folder sa tabi ng Solar2.exe. Panatilihin ang Content\Languages\strung.en.txt. Hindi pinapalitan ng patch ang mga orihinal na font.
4. Sa config.txt, idagdag ang tl sa kasalukuyang listahan ng AvailableLanguages. Panatilihin ang en at ang iba pang code. Kung English lang ang nakalista, halimbawa ang AvailableLanguages=en,tl
5. Buksan ang laro, piliin ang Tagalog sa Settings, at ilapat ang pagbabago. Kung kailangan, isara ang laro at baguhin ang kasalukuyang entry sa Language=tl. I-save ang config.txt at buksang muli ang laro.
6. Kung walang pagpipiliang Tagalog, tiyaking nasa tamang folder ng laro ang strung.tl.txt at tama ang config.txt na binabago mo. Suriin ang pagkakasulat ng tl at tiyaking iisa lang ang entry na AvailableLanguages. Kung mali ang lumalabas na teksto, itala ang bahagi ng laro at kumuha ng screenshot.
7. Para alisin ang patch, isara ang laro. Ibalik ang dating strung.tl.txt mula sa backup o burahin ito kung wala noon. Piliin ang English sa Settings o gamitin ang Language=en sa config.txt habang sarado ang laro. Alisin lang ang tl sa AvailableLanguages kung hindi na kailangan, at panatilihin ang ibang code. Maaari ring ibalik ang backup ng config.txt para sa dating mga setting.

## Mga pagbabago

Sa v002, mga paglalarawan at gabay lamang na may dalawang wika ang na-update. Hindi nagbago ang mga file ng laro at nananatiling available ang nakaraang release.

## Mag-ulat ng problema

Kung may mali sa salin o sa pagpapakita ng teksto, ilagay ang bersiyon ng patch, Windows build, GPU, at bahagi ng laro. Kung maaari, magdagdag ng screenshot at ng orihinal na teksto.

[GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues)

Kung maraming language pack ang naka-install, idagdag ang mga code sa kasalukuyang linya ng AvailableLanguages, na pinaghihiwalay ng kuwit, halimbawa AvailableLanguages=en, fr, de, tl (kung naka-install na rin ang French at German). Panatilihin ang en at iba pang naka-install na code. Ang mga pack na may parehong code ay gumagamit ng iisang language file; maaari ring mapalitan ng iba't ibang custom-font pack ang parehong apat na Venus font file. Huwag pagsamahin ang mga custom-font pack na hindi pa nasusuri ang compatibility; ibalik muna ang orihinal na mga font bago magpalit.

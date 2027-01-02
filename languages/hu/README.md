# Solar 2 — Magyar

A Solar 2 magyar nyelvi csomagja magyarul teszi elérhetővé az űrbeli kaland játékbeli menüinek, küldetéseinek, tárgyainak és felületi szövegeinek fordítását. A Cosmic Rosetta magyarítása közösségi, nem hivatalos előzetes kiadás; meglévő Solar 2-példányhoz készült. A játékélmény során észlelt nyelvi vagy megjelenítési hibák javításában a játékosok is részt vehetnek.

**Magyar · v001 · `hu`**

- [![Solar2-Magyar-v001.zip — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.3.0/Solar2-Magyar-v001.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Magyar-v001.zip)
- [INSTALL.txt](INSTALL.txt) · [Installation (English)](INSTALL.en.txt)
- [TRANSLATIONS.csv](TRANSLATIONS.csv)

## INSTALL.txt

Solar 2: Cosmic Rosetta — Magyar v001

Solar 2: Cosmic Rosetta – Magyar nyelvi csomag
Telepítési útmutató

Ez egy nem hivatalos közösségi fordítás meglévő Solar 2-példányhoz, nem önálló játék. Windows rendszerhez készült; egyes összeállításokat a kiadó tesztelt, de minden platformra, verzióra, képernyőre és nyelvkombinációra nincs teljes körű ellenőrzés.

1. Zárd be teljesen a játékot. Készíts biztonsági másolatot a Dokumentumok/My Games/Solar2/config.txt fájlról (ha a Dokumentumok mappa át van irányítva, keresd meg a meglévő fájlt), valamint a már meglévő Content/Languages/strung.hu.txt fájlról, ha van ilyen. Ez a csomag nem írja felül a betűkészleteket.
2. Bontsd ki a ZIP-fájlt, és egyesítsd a Content mappáját a Solar2.exe mellett található Content mappával. Az eredeti Content/Languages/strung.en.txt fájlt ne töröld.
3. Nyisd meg a meglévő config.txt fájlt. Az AvailableLanguages sorhoz vesszővel elválasztva add hozzá a hu kódot. Például:
AvailableLanguages=en, hu
Ha a francia és német fordítás is telepítve van:
AvailableLanguages=en, fr, de, hu
Csak a telepített nyelveket sorold fel, és őrizd meg az en kódot és a többi meglévő kódot. Ne hozz létre második AvailableLanguages sort.
4. Indítsd el a Solar 2-t, válaszd ki a magyar nyelvet a beállításokban, és alkalmazd. Ha szükséges, zárd be a játékot, a meglévő Language sort módosítsd Language=hu értékre, mentsd el, majd indítsd újra.
5. Ellenőrizd a menüket, küldetéseket, párbeszédeket és a kezelőfelületet. Több szöveges csomag külön nyelvkóddal együtt is használható lehet; különböző, saját betűkészleteket felülíró csomagok együttes működése nincs garantálva.

Eltávolítás
Zárd be a játékot. A meglévő Language sort állítsd Language=en értékre. A hu kódot csak akkor távolítsd el az AvailableLanguages sorból, ha már nincs rá szükséged; az en és a többi kód maradjon meg. Csak a telepített Content/Languages/strung.hu.txt fájlt távolítsd el, vagy állítsd vissza a korábbi magyar fájl biztonsági másolatát. Betűkészletet nem kell visszaállítani. Szükség esetén állítsd vissza a mentett konfigurációt és indítsd újra a játékot.

A fordítási és megjelenítési hibákat a csomagverzió, a játékverzió, a platform, a hiba helye és lehetőség szerint képernyőkép megadásával jelentsd: https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs


Magyar anyanyelvű játékosokat és magyarul, illetve angolul beszélő önkénteseket várunk a fordítás, a küldetésnevek és a játékkifejezések pontosítására. Javaslatot vagy képernyőképes hibajelentést a GitHub Issues felületén küldhetsz; a szerkeszthető fordításhoz pull requesttel is hozzájárulhatsz. Programozási ismeret nem szükséges. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [GitHub pull requests](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/pulls) · [CONTRIBUTING.md](../../CONTRIBUTING.md)

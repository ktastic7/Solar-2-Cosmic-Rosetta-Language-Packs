# Solar 2: Cosmic Rosetta

Community language packs for Solar 2, collected in one repository. Visit the [Solar 2 Strategy Guide](https://solar2.standardof.net/). An existing copy of the game is required. These downloads are optional language patches, not the game itself.

## Download language packs

**Collection v0.1.0 — preview.** Choose one ZIP for your preferred language. Individual package version numbers are preserved.

| Language | Native name | Game code | Compatibility | Download |
| --- | --- | --- | --- | --- |
| Arabic (phonetic Latin) | Arabic transliteration | `ar` | Preview — original fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Arabic-Latin-v002.zip) |
| Arabic (Arabic script) | العربية | `ar` | Experimental — replaces fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Arabic-Script-v002.zip) |
| Bengali (Bangladesh) | বাংলা | `bn` | Experimental — replaces fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Bengali-Bangladesh-v001.zip) |
| Portuguese (Brazil) | Português (Brasil) | `pt` | Preview — original fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Portuguese-Brazil-v001.zip) |
| Russian | Русский | `ru` | Preview — original fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Russian-v001.zip) |
| Spanish (Mexico) | Español (México) | `es` | Preview — original fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Spanish-Mexico-v001.zip) |
| Spanish (Puerto Rico) | Español (Puerto Rico) | `es` | Preview — original fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Spanish-PuertoRico-v001.zip) |
| Tagalog | Tagalog | `tl` | Preview — original fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Tagalog-v001.zip) |
| Simplified Chinese | 简体中文 | `zh` | Experimental — replaces fonts | [Download ZIP](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/raw/main/releases/v0.1.0/Solar2-Simplified-Chinese-v002.zip) |

[Release archive and checksums](releases/v0.1.0/) · [SHA-256 checksums](releases/v0.1.0/SHA256SUMS.txt)

## Installation (Windows)

1. Close Solar 2. Make a backup of your existing `config.txt` in `Documents\My Games\Solar2` (Documents may be redirected). Back up any installed language file using the same code.
2. Extract **one** chosen ZIP and read its included `INSTALL.txt`.
3. Merge its `Content` folder into your Solar 2 installation, beside `Solar2.exe`. Keep the original English file. **For font-replacing packs, back up all four original `Content/Fonts/Venus_*.xnb` files before replacing them.**
4. Edit the existing `AvailableLanguages` entry in `config.txt` to include the language code from the table, keeping `en` and other existing codes. Example: `AvailableLanguages=en,pt`.
5. Start Solar 2 and select the language in Settings. If necessary, close the game and change the existing `Language` entry to the desired code before restarting.

## Compatibility and testing

- The packages were prepared for the tested Windows build of Solar 2. Other builds, Linux/macOS, and Steam Deck have not been verified.
- All nine archives passed checksum, ZIP integrity, 569-key coverage, placeholder and input-token checks. The worker also checked the game's managed language loader and font coverage. Full in-game testing, GPU rendering, layout, and native-speaker sign-off are still pending.
- Arabic Latin is a phonetic transliteration, not Arabic script. Both Arabic variants share `ar`. Both regional Spanish variants share `es`. Install only one variant of each.
- Arabic script uses a visual-order workaround; automatic wrapping and mixed-direction labels can be incorrect.
- Bengali uses pre-rendered shaped word glyphs. Dynamic Bengali text outside the prepared vocabulary, layout and GPU loading are not verified. Allow approximately 152 MB for the extracted Bengali pack.
- Simplified Chinese, Bengali and Arabic script replace the same four shared font files. **Do not stack font-replacing packs**: use one at a time, restoring original fonts before switching. Text-only packs use the original game fonts.
- The Simplified Chinese pack builds on a community translation, as noted in its included installation instructions. Original credits and notices in the supplied packages have been preserved.

## Uninstall or switch packs

Close the game. Back up your current configuration, switch back to `en`, remove the added language code from `AvailableLanguages` if no longer needed, and remove only the corresponding `strung.CODE.txt` file. If replacing an existing variant, restore your backed-up file instead. Restore the original Venus fonts after uninstalling any font-replacing pack. Never delete the original English file.

## Feedback

Please [open an issue](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues) for mistranslations, missing glyphs or layout problems. Include the pack filename/version, game version, operating system, relevant screen or mission, and a screenshot if possible.

Solar 2 and its original assets belong to their respective rights holders. This repository distributes community patches only; no rights to the base game are granted.

# Contributing to Cosmic Rosetta

Help make Solar 2 available to more players. We welcome native speakers who can improve wording, bilingual English speakers who can compare the translation with the original meaning, players who can test the language packs in-game, and volunteers interested in adding a new language. You do not need to know how to program.

The published packs are previews; native-speaker review and full visual in-game testing are still pending. Your feedback can make a real difference.

## Choose how to contribute

- **Suggest a correction:** [open a translation issue](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md). A single typo or a confusing instruction is enough to help.
- **Edit the translation directly:** open the relevant `TRANSLATIONS.csv` on GitHub and propose changes through a pull request. Follow the instructions below.
- **Test a released pack:** [submit a test report](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=language-pack-testing.md), or [report a rendering issue](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=rendering-problem.md).
- **Propose a new language or variant:** [open a language request](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=language-request.md). No new game language code or package structure needs to be decided by the contributor.
- **Check the published translations:** [download the current release](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases) and follow the matching localized installation guide.

## Find your translation

| Language | Locale | Editable source |
| --- | --- | --- |
| Arabic (phonetic Latin) | `ar-Latn` | [TRANSLATIONS.csv](languages/ar-Latn/TRANSLATIONS.csv) |
| Arabic (Arabic script) | `ar` | [TRANSLATIONS.csv](languages/ar/TRANSLATIONS.csv) |
| Bengali (Bangladesh) | `bn-BD` | [TRANSLATIONS.csv](languages/bn-BD/TRANSLATIONS.csv) |
| Portuguese (Brazil) | `pt-BR` | [TRANSLATIONS.csv](languages/pt-BR/TRANSLATIONS.csv) |
| Russian | `ru` | [TRANSLATIONS.csv](languages/ru/TRANSLATIONS.csv) |
| Spanish (Mexico) | `es-MX` | [TRANSLATIONS.csv](languages/es-MX/TRANSLATIONS.csv) |
| Spanish (Puerto Rico) | `es-PR` | [TRANSLATIONS.csv](languages/es-PR/TRANSLATIONS.csv) |
| Tagalog | `tl` | [TRANSLATIONS.csv](languages/tl/TRANSLATIONS.csv) |
| Simplified Chinese | `zh-Hans` | [TRANSLATIONS.csv](languages/zh-Hans/TRANSLATIONS.csv) |
| Amharic | `am` | [TRANSLATIONS.csv](languages/am/TRANSLATIONS.csv) |
| Belarusian | `be` | [TRANSLATIONS.csv](languages/be/TRANSLATIONS.csv) |
| Czech | `cs` | [TRANSLATIONS.csv](languages/cs/TRANSLATIONS.csv) |
| Dutch | `nl` | [TRANSLATIONS.csv](languages/nl/TRANSLATIONS.csv) |
| French | `fr` | [TRANSLATIONS.csv](languages/fr/TRANSLATIONS.csv) |
| German | `de` | [TRANSLATIONS.csv](languages/de/TRANSLATIONS.csv) |
| Gujarati | `gu` | [TRANSLATIONS.csv](languages/gu/TRANSLATIONS.csv) |
| Hausa | `ha` | [TRANSLATIONS.csv](languages/ha/TRANSLATIONS.csv) |
| Hindi | `hi` | [TRANSLATIONS.csv](languages/hi/TRANSLATIONS.csv) |
| Hungarian | `hu` | [TRANSLATIONS.csv](languages/hu/TRANSLATIONS.csv) |
| Indonesian | `id` | [TRANSLATIONS.csv](languages/id/TRANSLATIONS.csv) |
| Persian (Iran) | `fa-IR` | [TRANSLATIONS.csv](languages/fa-IR/TRANSLATIONS.csv) |
| Italian | `it` | [TRANSLATIONS.csv](languages/it/TRANSLATIONS.csv) |
| Japanese | `ja` | [TRANSLATIONS.csv](languages/ja/TRANSLATIONS.csv) |
| Kazakh | `kk` | [TRANSLATIONS.csv](languages/kk/TRANSLATIONS.csv) |
| Korean | `ko` | [TRANSLATIONS.csv](languages/ko/TRANSLATIONS.csv) |
| Malay | `ms` | [TRANSLATIONS.csv](languages/ms/TRANSLATIONS.csv) |
| Polish | `pl` | [TRANSLATIONS.csv](languages/pl/TRANSLATIONS.csv) |
| Romanian | `ro` | [TRANSLATIONS.csv](languages/ro/TRANSLATIONS.csv) |
| Swahili | `sw` | [TRANSLATIONS.csv](languages/sw/TRANSLATIONS.csv) |
| Traditional Chinese (Taiwan) | `zh-Hant-TW` | [TRANSLATIONS.csv](languages/zh-Hant-TW/TRANSLATIONS.csv) |
| Turkish | `tr` | [TRANSLATIONS.csv](languages/tr/TRANSLATIONS.csv) |
| Ukrainian | `uk` | [TRANSLATIONS.csv](languages/uk/TRANSLATIONS.csv) |
| Urdu | `ur` | [TRANSLATIONS.csv](languages/ur/TRANSLATIONS.csv) |
| Uzbek | `uz` | [TRANSLATIONS.csv](languages/uz/TRANSLATIONS.csv) |
| Vietnamese | `vi` | [TRANSLATIONS.csv](languages/vi/TRANSLATIONS.csv) |
| Bulgarian | `bg` | [TRANSLATIONS.csv](languages/bg/TRANSLATIONS.csv) |
| Danish | `da` | [TRANSLATIONS.csv](languages/da/TRANSLATIONS.csv) |
| Finnish | `fi` | [TRANSLATIONS.csv](languages/fi/TRANSLATIONS.csv) |
| Greek | `el` | [TRANSLATIONS.csv](languages/el/TRANSLATIONS.csv) |
| Norwegian Bokmål | `nb` | [TRANSLATIONS.csv](languages/nb/TRANSLATIONS.csv) |
| Portuguese (Portugal) | `pt-PT` | [TRANSLATIONS.csv](languages/pt-PT/TRANSLATIONS.csv) |
| Spanish (Spain) | `es-ES` | [TRANSLATIONS.csv](languages/es-ES/TRANSLATIONS.csv) |
| Swedish | `sv` | [TRANSLATIONS.csv](languages/sv/TRANSLATIONS.csv) |
| Thai | `th` | [TRANSLATIONS.csv](languages/th/TRANSLATIONS.csv) |

The [English reference](reference/English/STRINGS.csv) is the comparison baseline. The [source registry](source-registry.json) records each editable source file and its build mode. The [language registry](language-registry.json) identifies the current published packs and documentation.

The folder locale identifies the precise language, script or regional variant. Solar 2's internal game codes may be shared: the two Arabic packs use `ar`, and Mexican and Puerto Rican Spanish use `es`, and both Chinese packs use `zh`. Spain Spanish and European Portuguese use full codes and require the separate [experimental regional selector](regional-selector/README.md). Make changes in the correct locale folder.

## Edit a translation

Open the applicable `TRANSLATIONS.csv`. Each row contains:

| Column | Purpose |
| --- | --- |
| `key` | Stable game string identifier. Do not edit. |
| `english` | Reference English text. Do not edit. |
| `translation` | Localized text. Edit this column only. |

1. Read the English reference and current translation in context. If the wording is ambiguous, describe where it appears in the game or include a screenshot.
2. Edit only the translation field for the affected row(s). Preserve the CSV header, every key, English value, row order, UTF-8 encoding and proper CSV quoting. There are 569 rows per currently supported locale. In a spreadsheet editor, ensure export remains UTF-8 CSV and that values are not converted to dates, numbers or formulas. A plain text editor or GitHub's editor also works.
3. Match your locale's vocabulary, punctuation, spelling and tone. Make phrasing natural for native speakers while preserving the gameplay meaning of the original. Keep terminology consistent across menus, dialogue and missions. For the Latin Arabic variant, follow its transliteration convention; do not substitute Arabic-script text.
4. Preserve the exact game format tokens in each translation. For instance, `{0}`, `{1}`, `{0:0}` or an input tag such as `<...>` must not be translated, renamed, deleted or duplicated. The tags in a specific row, not the examples here, are the authoritative tokens. Keep literal `\n` sequences as written for in-game line breaks; do not insert actual line breaks in a field. Keep formatting and control tokens intact.
5. Prefer a focused change to one locale and a manageable group of related rows. Explain significant wording changes in the issue or PR, including any ambiguities you spotted. Do not paste a complete game installation, executable, original font asset or an unauthorized third-party translation.

If you notice a missing or incorrect English reference, conflicting keys, or a change that would need to modify a game format token, open an issue instead of silently changing the reference. A maintainer can review it against the game separately.

### Propose an edit using GitHub

1. In the relevant CSV, use GitHub's edit control (fork the repository if prompted), or fork and edit locally.
2. Review the diff and ensure only intended translation fields changed.
3. Open a pull request with the affected locale, the reason for the change and any relevant issue number, screenshots or testing notes.
4. Wait for independent review and structural validation. Translation changes may require a native or bilingual reviewer, and generated font or rendering changes must receive appropriate technical and in-game checks.

Maintainers review proposed changes; merging a translation correction does **not** automatically publish a language pack. New packages are built and published as separate, reviewed releases when ready. If you need help with GitHub, an issue is just as welcome as a pull request.

## Source files vs. installable packs

The editable CSVs contain natural, logical translation text; they are not files that Solar 2 reads directly. Do not edit files inside the released ZIP or manually submit generated font assets as the canonical source.

| Locale(s) | Build mode |
| --- | --- |
| All text-only locales (23 packs) | Direct conversion to the game's language file |
| Arabic script, Persian, Urdu | Logical source; build performs visual shaping and reordering |
| Bengali, Hindi, Gujarati, Thai | Logical source; build generates the word-atlas representation and associated font data |
| Simplified and Traditional Chinese, Amharic, Japanese, Korean, Vietnamese | Logical source with extended font coverage |

The thirteen font-replacing packs share the same original Venus font files. Never stack them; restore the original fonts before installing another. Font generation and verification are separate from language review, and may require the maintainer's compatible local development environment and lawfully obtained game/font input files. Those inputs are not distributed as part of the editable source. Bengali's encoded word-glyph output and Arabic's reordered visual strings are not human-editable translation sources.

Each locale contains `INSTALL.txt` and `INSTALL.en.txt` corresponding to the current pack version; repository guides for earlier packs may include newer compatibility guidance while historic ZIP bytes remain unchanged. Package builds use those instructions alongside the generated translation and any required fonts. If an installation instruction needs a change, propose a separate documentation update. Old v0.1.0 and v0.2.0 collections, ZIPs, archive paths and checksums remain available for existing link compatibility; new installable ZIPs will be distributed as versioned [GitHub Release assets](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases), rather than committed as additional duplicate ZIP files.

The [release naming map](RELEASE-NAMES.md) lists current asset names and historical repository ZIP paths. Old direct release URLs may no longer resolve after the rename.

## Local source validation (optional for contributors)

Maintainers and contributors with Python available can run `python tools/rosetta.py validate` from the repository root to check all current editable sources. See [the build and validation instructions](tools/README.md) for preparing new language packs and the offline font-related build procedure. Regular translation reviewers do not need to build a pack locally to make a useful suggestion.

## Participation and permissions

Submit your own work or material you have permission to share. By contributing a translation suggestion or correction, please authorize the maintainers to incorporate it, revise it, and redistribute it in the community language patches. If you are proposing work that is not your own, explain where it came from and whether you have permission to contribute it; do not submit material unless you have the necessary permission.

Do not upload full copies of the game, proprietary third-party assets, private logs or confidential material. This is guidance for participation in the translation project, not a blanket license or a grant of rights to the base game.

## Testing and reporting problems

Test on an existing authorized game installation. Start with the [language pack releases](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases) and the matching installation guide. Back up your configuration, any same-code language file and the original fonts before making changes.

Useful checks include:

- Menu/navigation text, dialogs, options and mission instructions are comprehensible and accurate.
- Placeholders, button/input prompts and line breaks display correctly.
- There are no clipped, missing, mirrored, misplaced or garbled characters.
- Text fits at different resolutions; for Arabic script and Bengali, check wrapping and mixed-script labels.
- Leave clear results separating what was tested from what was not tested.

Include the exact locale and ZIP/package version, game version, operating system, GPU where relevant, screen or mission, steps to reproduce, expected vs. observed text, useful screenshots, and the string key if you can identify it. Do not include personal details or private files in reports.

Structural checks can catch missing keys, token mismatches or malformed source files, but they do not prove translation quality or in-game visual correctness. Do not claim that a build is native-speaker-reviewed, tested or compatible with an untested system unless that review actually occurred.

## Recognition

We keep optional credits in [CONTRIBUTORS.md](CONTRIBUTORS.md). Tell us in your issue or PR if and how you would like to be recognized (a GitHub handle or chosen public name, locale and contribution role are sufficient). Otherwise contributions can remain unlisted. Do not add private information or another person's name without permission.

Thanks for helping improve Cosmic Rosetta!

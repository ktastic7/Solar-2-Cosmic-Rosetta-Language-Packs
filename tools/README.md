# Build and verification tools

Contributors normally edit only the translated text in a locale's `TRANSLATIONS.csv`. The repository stores logical, human-readable source, not generated release ZIPs. These tools use Python 3.10+ and the standard library; no game installation or network connection is needed for structural validation.

## Validate a contribution

From the repository root:

```sh
python tools/rosetta.py validate
python -m unittest discover -s tools -p 'test_*.py'
```

Validation checks all registered locales against the pinned 569-row English baseline, exact keys and English text, no duplicate/missing/extra rows, nonempty translations for nonempty English, placeholder and input-tag counts, literal backslash-n counts, single-line text and original-font character coverage for direct modes. Six intentionally empty English entries are allowed to remain empty. A localized entry may supply text for an otherwise empty baseline entry (as the existing Chinese pack does). Validation does **not** certify linguistic accuracy, screen fit, bidirectional layout, or game rendering.

GitHub's read-only **Validate translations** workflow runs the same commands on pull requests and on manual request. It has no release-writing permissions or publication step. Never run unreviewed contributor build scripts against a local game installation.

## Build direct text packs

Direct modes: all text-only packs listed as `direct` in the source registry (31 packs). Example, assuming Portuguese is currently v002:

```sh
python tools/rosetta.py build --locale pt-BR --version v003 --output dist
```

Use the version in `source-registry.json` to choose a strictly newer explicit v### pack version. The build writes exactly the game's language file and both native-language and English install documents; it updates the published version references in the generated instructions, not the checked-in instructions. It fails if the destination ZIP already exists. Content, member order, file permissions and timestamps are stable for the same source, version and Python/ZIP implementation. No game binaries, release credentials, source CSV, helper tool or audit files enter the ZIP.

## Offline builds for font packs

All thirteen font-replacing packs need specialized preparation. See the source registry for each build mode. Do **not** copy logical Arabic, Persian, Urdu, Bengali, Hindi or Gujarati directly into the installed language file. Their prepared payloads require four generated Venus XNB files:

- Arabic: logical text is transformed to shaped visual-order text with Windows ICU; original glyphs remain and required Arabic forms are added.
- Bengali: whole shaped words are assigned private-use codepoints using a generated word atlas; the word map must decode back to the current logical source.
- Chinese: text remains logical, but missing Chinese glyphs must be added to the font atlases.

The `tools/worker` directory contains the existing PowerShell/C# local worker algorithms and non-binary glyph coverage metadata, adapted only to make baseline initialization reproducible. The scripts do not download game assets. They require a trusted, locally supplied Solar 2 archive matching the supported baseline, a Windows system, PowerShell 7.5+ (`pwsh`), its normal .NET reference assemblies and System.Drawing.Common/GDI+; Arabic also requires the Windows ICU exports used by the worker. Supply fonts for which the necessary usage and redistribution permissions are established before producing public packages. The prior pipeline selected Arial for Arabic, Nirmala UI for Bengali, and Microsoft YaHei for Chinese. Do not assume availability or distribution rights for those fonts on a new machine.

The following is the **maintainer** offline procedure, not a CI requirement. The current Python tool checks structural evidence and the prior worker code was used with the existing releases. These commands have not been rerun on Windows as part of introducing the contributor workflow, and no new in-game/GPU results are claimed here.

### 1. Initialize a disposable local worker

Run PowerShell from the repository root:

```powershell
New-Item -ItemType Directory -Path local-worker
Copy-Item -Recurse tools/worker local-worker/worker
# Place your authorized local archive at local-worker/worker/Solar 2.zip.
$w = "./local-worker/worker/0-Translation Patches"
& "$w/Initialize-LocalBaseline.ps1"
```

The archive must contain the `Solar 2/` directory, supported `Content/Languages/strung.en.txt`, original `Content/Fonts/Venus_{10,12,14,30}.xnb`, and required game-loader assemblies (`MonoGame.Framework`, `SpriteSheetRuntime`, `PowerRuntime`, `Power`, `BinaryFormatDataStructure`, `Solar2.Core`, `Solar2`). The initializer extracts only the English baseline and verifies its SHA-256. The validation helper extracts the required assemblies into a temporary local directory. Treat that archive as executable trusted input, never a contributor attachment. Keep all game files and working outputs out of Git.

### 2. Prepare one pack

Use fresh output directories. For example, Arabic, starting from the editable logical CSV:

```powershell
python tools/rosetta.py export-worker --locale ar --output local-worker/ar-source
& "$w/Build-Arabic-Visual-v002.ps1" -SourceDirectory local-worker/ar-source -VisualDirectory local-worker/ar-visual
& "$w/Build-Indexed-Localization.ps1" -SourceDirectory local-worker/ar-visual -LanguageCode ar -OutputDirectory local-worker/ar-package
& "$w/Build-Language-Fonts.ps1" -PatchDirectory local-worker/ar-package -LanguageCode ar -FontFamily Arial
Copy-Item -Recurse local-worker/ar-visual local-worker/ar-package/Visual-Source
& "$w/Verify-Indexed-Localization.ps1" -SourceDirectory local-worker/ar-visual -PackageDirectory local-worker/ar-package -LanguageCode ar
& "$w/Verify-Language-Fonts.ps1" -PatchDirectory local-worker/ar-package -LanguageCode ar
```

Bengali:

```powershell
python tools/rosetta.py export-worker --locale bn-BD --output local-worker/bn-source
& "$w/Build-Indexed-Localization.ps1" -SourceDirectory local-worker/bn-source -LanguageCode bn -OutputDirectory local-worker/bn-package -WordPattern '[\u0964\u0965\u0980-\u09FF\u200C\u200D]+' -FontFamily 'Nirmala UI'
& "$w/Verify-Indexed-Localization.ps1" -SourceDirectory local-worker/bn-source -PackageDirectory local-worker/bn-package -LanguageCode bn
& "$w/Verify-Language-Fonts.ps1" -PatchDirectory local-worker/bn-package -LanguageCode bn
```

For Bengali, additionally inspect the word atlas with the `Word-Atlas-Audit.cs` helper (nonempty added tiles, edge ink and bounds); retain the generated `word-map.json` in the local package for the Python decode gate. 

Simplified Chinese:

```powershell
python tools/rosetta.py export-worker --locale zh-Hans --output local-worker/zh-source
& "$w/Build-Indexed-Localization.ps1" -SourceDirectory local-worker/zh-source -LanguageCode zh -OutputDirectory local-worker/zh-package
& "$w/Build-Language-Fonts.ps1" -PatchDirectory local-worker/zh-package -LanguageCode zh -FontFamily 'Microsoft YaHei'
& "$w/Verify-Indexed-Localization.ps1" -SourceDirectory local-worker/zh-source -PackageDirectory local-worker/zh-package -LanguageCode zh
& "$w/Verify-Language-Fonts.ps1" -PatchDirectory local-worker/zh-package -LanguageCode zh
```

### 3. Verify, attest, package

Check the worker outputs, successful loader/coverage/decode verification, font permissions, and screen rendering with the installed patch on a backup/restorable game copy. Arabic automatic wrapping, dynamic substitutions, alignment and mixed direction remain limited because the game is not a general-purpose RTL renderer. Bengali's atlas supports mapped words, not arbitrary dynamic Bengali text. Check the smallest font size, mission instructions, settings, long labels, installation and restoration. Obtain a bilingual review when possible.

Only after those maintainer checks pass, record an attestation bound to the current CSV, concrete game text, font hashes, and applicable shaping/word-map evidence. Example using Arabic, assuming its published version is v003:

```powershell
python tools/rosetta.py attest-prepared --locale ar --prepared local-worker/ar-package --confirm-worker-verification
python tools/rosetta.py build --locale ar --version v004 --output dist --prepared local-worker/ar-package
```

Apply the same commands with `bn-BD` / `local-worker/bn-package` or `zh-Hans` / `local-worker/zh-package` and their newer versions. Attestation performs structural checks and records the maintainer's confirmation; it is not an independently certified rendering test. The ZIP builder rechecks its hashes and refuses stale or missing evidence. For Arabic-script Arabic, Persian and Urdu, Python checks that provided visual rows match the installed file, but cannot rerun Windows ICU or establish the correctness of visual ordering; this is a manual verification requirement. For the XNB files it checks format header, file length and hashes; full glyph/bounds/original-pixel auditing is performed offline by the worker.

Do not distribute the local game archive, baseline raw file, worker temporary DLLs, evidence files, or font source files. Re-run the preparation and attestation in a fresh directory after any source/font change.

## Maintainer-only release checklist

1. Merge reviewed sources; run structural validation and the unit tests against the exact source revision to be released. Use a fresh working directory and the current live release registry.
2. Build only the changed locale(s) at a new per-pack version; test extracted ZIP contents, language selection, relevant screens and restoration in a backup game installation. Include both install documents. Do not overwrite an older published archive.
3. Verify each asset SHA-256 (the build prints its digest; `Get-FileHash -Algorithm SHA256` on Windows or `sha256sum` on Linux). Prepare release notes listing what changed, known limitations, reviewed/tested status, pack versions, and an accompanying SHA-256 manifest. Include unchanged packs from the previous verified release as needed if creating a complete collection.
4. Update the affected source registry version(s), checked-in bilingual install version references, existing public download registry and README links together. Review those changes and commit the audited release metadata to the same revision the new release tag identifies. Do not claim a new version is available until the corresponding asset exists.
5. Create a new **draft** GitHub Release under a new collection version tag (for example `v0.3.0`), attach the verified ZIPs and checksum manifest as release assets, then publish manually after review. Use the ASCII archive prefixes in source-registry.json and the native labels in language-registry.json when attaching ZIP assets. Set each GitHub asset label with the release asset API. Keep prior published release assets and history unchanged after this naming migration. Do not put generated ZIPs back into the source tree.
6. Verify the public download links, ZIP manifests and checksums; confirm the published metadata and source match the new release. Never automate publication from pull requests.

The [release naming map](../RELEASE-NAMES.md) records the v0.1.0 and v0.2.0 renames and historical repository paths. Release manifests and checksums refer to the current release asset names. For an archived repository ZIP, use the manifest’s repository_archive field to locate the unchanged file. For release-only packages, download or build the exact release assets into a clean directory and run `python tools/verify-release-archive.py v0.4.0 --assets-dir dist` to verify the manifest, SHA-256 list, asset names, ZIP integrity, and exact members. This also rejects a selector script or auxiliary selector ZIP in the pack release.

These tools do not create tags, push commits, publish releases, or upload files. Keep `dist/`, `local-worker/` and Python caches untracked.

## Additional v0.3.0 build modes

- `glyph-font`: Amharic, Japanese, Korean, Traditional Chinese (Taiwan) and Vietnamese use the same indexed text and extended-font workflow as Chinese. Use a font with verified coverage and authorized redistribution; do not assume the original worker font is available.
- `arabic-visual`: Persian and Urdu use the same visual-source pipeline as native Arabic. Preserve the source and visual rows separately.
- `indic-word-atlas`: Hindi and Gujarati use the same word-atlas workflow as Bengali with the language-specific script range (Hindi `[\u0900-\u097F\u200C\u200D]+`; Gujarati `[\u0964\u0965\u0A80-\u0AFF\u200C\u200D]+`). The Python validator checks that all PUA glyphs decode exactly to the logical source, and rejects unused or missing map entries. Verify font coverage, rendering and licensing before attesting.

Existing v0.3.0 ZIPs are rewrapped worker payloads with bilingual instructions, not regenerated Windows fonts. Game members are byte-identical to the intake. New releases are release assets only; historical repository ZIP paths are retained.


## Additional v0.4.0 modes

**Regional languages:** `pt-PT` and `es-ES` use their exact mixed-case regional game codes and direct text-mode packaging. The legacy `pt` and `es` packs retain their existing files and compatibility. The separate [regional selector component](../regional-selector/) is repository source only; it is **never included** in a language ZIP or a standalone release asset. It is experimental, game-version-dependent, and requires separate review and backup/restore testing on a trusted local installation. The regional ZIPs contain only one text file and the two installation documents; the selector cannot be installed automatically by the pack builder.

**Thai:** `thai-word-atlas` uses the same logical/decode verification contract as other word-atlas modes, with the Thai script range. Keep the current 569-row logical source and a locally prepared output directory containing:

- `Content/Languages/strung.th.txt` encoded with private-use glyphs, not raw Thai script;
- four matching `Content/Fonts/Venus_{10,12,14,30}.xnb` files;
- `word-map.json` mapping unique PUA codepoints to Thai spans;
- four matching `Venus_{10,12,14,30}.glyphs.txt` glyph inventories exported by the local worker.

The Python gate verifies the entire decoded translation, absence of missing/unused or duplicate map entries, all four XNB headers/file lengths, and that each glyph inventory covers every encoded character. The evidence hashes are included in the maintainer attestation and checked again at build time. The glyph lists are worker-supplied evidence, not independent proof of internal rendering or atlas correctness. The worker's atlas generation and game-loader/display/restore tests remain separate; use a trusted, locally supplied preparation workflow, never download or redistribute game binaries. The current v0.4.0 candidate reuses the verified incoming Thai font assets, not regenerated Windows output.

Example:

```powershell
python tools/rosetta.py export-worker --locale th --output local-worker/th-source
# Local Thai worker creates the fully verified payload and map/inventories under local-worker/th-package.
python tools/rosetta.py attest-prepared --locale th --prepared local-worker/th-package --confirm-worker-verification
python tools/rosetta.py build --locale th --version v002 --output dist --prepared local-worker/th-package
```

All Thai evidence stays outside the ZIP; only the four XNBs, encoded language text, and two installation documents are packaged.

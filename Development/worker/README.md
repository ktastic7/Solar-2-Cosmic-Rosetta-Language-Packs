# Language pack development tools

These files extend the offline [worker](../../tools/worker) used during early language pack development. For current translations, edit the [locale CSV files](../../languages) and follow the [maintainer guide](../../tools/README.md).

## Prepare a scratch copy

From the repository root in PowerShell 7.5 or later on Windows, copy both trees into a fresh directory. The scripts resolve sibling folders relative to their own location. Some edit input files in place.

```powershell
$worker = Join-Path $PWD 'local-worker/experiments'
if (Test-Path -LiteralPath $worker) { throw 'Choose a fresh worker directory' }
New-Item -ItemType Directory -Path $worker -Force | Out-Null
Copy-Item -Path 'tools/worker/*' -Destination $worker -Recurse
Copy-Item -Path 'Development/worker/*' -Destination $worker -Recurse -Force
$patches = Join-Path $worker '0-Translation Patches'
$tools = Join-Path $worker '0-Translation Tools'
```

For baseline and game loader checks, place your trusted local `Solar 2.zip` in the scratch directory beside the two folders. Run `& "$patches/Initialize-LocalBaseline.ps1"` to verify the archive and extract the English reference. The loader tests execute game code. Use a trusted installation and a fresh PowerShell process for each test.

## Review a draft

The historical draft format is a JSON object keyed by zero-based string index. Each optional review file contains one `index|replacement` per line. Use a new destination for each import.

```powershell
$source = Join-Path $worker 'review-copy'
& "$tools/Import-Nllb-Draft.ps1" -Draft "$worker/draft.json" -Destination $source
& "$patches/Apply-Indexed-Edits.ps1" -SourceDirectory $source -EditsFile "$worker/edits.txt"
& "$patches/Verify-Logical-Structure.ps1" -SourceDirectory $source
```

The last check compares the row indices, placeholders, tags and literal line breaks against the baseline. Review the resulting wording before transferring edits to the locale CSV. The optional Windows draft generator takes a local CTranslate2 model directory, English file, checkpoint JSON path and target language code, in that order. Its Python dependencies are in `0-Translation Tools/requirements.txt`. Check model licensing before use.

## Other experiments

- The Thai tools use Node.js with Thai ICU segmentation. Give `Encode-Thai.cjs` a directory of three indexed parts, a fresh output directory and the worker's `Investigation` directory. Keep the generated word map with its encoded text.
- The font diagnostics check source coverage, inspect glyphs and preview rendered text. The Chinese and Arabic scripts use historical package directory names and locally supplied fonts. See the maintainer guide for worker prerequisites.
- The Spanish and Portuguese scripts apply regional substitutions to copies of earlier translations. Review each generated row. The Spain selector check takes a trusted game directory and two language files.
- `Verify-Localization.ps1` exercises the example overrides, rejected edits and game loader fallback. The small Chinese fixture supplies a single translated key so the loader can test a missing key.

Keep local inputs, model weights, generated packages and inspection outputs in the ignored `local-worker/` directory.

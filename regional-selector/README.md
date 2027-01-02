# Cosmic Rosetta — experimental regional language selector

**Standalone source component. Not included in any language-pack ZIP.** This component enables full regional culture names, rather than the original two-letter language selector, on the one game build identified by the SHA-256 hashes in [selector-patch.json](selector-patch.json). It does not provide translations, install language packs, or include original or patched game assemblies. It is an experimental opt-in for owner/developer testing, not a universally compatible patch.

## Files

| File | Purpose |
| --- | --- |
| [Install-Regional-Selector.ps1](Install-Regional-Selector.ps1) | Reviewable Windows PowerShell installer and restore mode |
| [selector-patch.json](selector-patch.json) | Exact worker-provided hash/byte patch recipe; two approved assembly targets |
| [verify_recipe.py](verify_recipe.py) | Read-only cross-platform verifier; never loads assemblies |
| [tests/test_recipe.py](tests/test_recipe.py) | Synthetic recipe-validation tests |
| [tests/Test-Regional-Selector.ps1](tests/Test-Regional-Selector.ps1) | Local Windows installer test using synthetic files only |
| [VALIDATION.md](VALIDATION.md) | Evidence, limitations, and next test checklist |

## Compatibility and precautions

- Windows and Windows PowerShell 5.1+ are the intended environment. The installer requires write access to the game directory. It does not request elevation, download files, execute assemblies or run programs.
- Before testing, close Solar 2 and stop any game updater. Back up the complete game directory and the current `config.txt` separately. Test on a disposable copy first.
- The recipe accepts only the exact original or exact modified versions of `Power.dll` and `Solar2.Core.dll` and refuses unsupported or unknown versions. The original files are saved as `Solar2-RegionalSelector-backup/Power.dll` and `Solar2-RegionalSelector-backup/Solar2.Core.dll` alongside the game.
- Both assemblies must pass preflight. The installer refuses to overwrite invalid backups or prepare a patched file when its original backup is missing. Its staging and rollback reduce the risk of a partial update, but two file replacements are not one atomic transaction. Never interrupt installation or restoration. Do not remove the backups.
- The patch is common to any regional language variant; do not install it separately for each language or restore it while another regional variant still needs it. Restoring the original DLLs disables selecting full regional codes.
- Existing normal text-only pack ZIPs are unaffected. One pack per identical game code remains necessary. The regional selector does not resolve shared font-file replacement conflicts.
- Steam or another distribution platform may overwrite modified assemblies during an update or integrity verification. Never apply an old recipe to a new build unless exact hashes match; a new build needs a separately reviewed recipe.

## Preview and install (experimental testing only)

1. Download or clone this repository from its trusted origin and inspect the two installer source files. Keep them together in this folder. Do not substitute scripts or recipes from third-party sites.
2. Open Windows PowerShell in this folder. Preview the operation with the full path to a disposable copy of the game directory containing the two DLLs:

   ```powershell
   .\Install-Regional-Selector.ps1 -GameDirectory 'C:\Games\Solar2-Testing' -WhatIf
   ```

   `-WhatIf` validates input assembly fingerprints, backup state, patch preconditions and output hashes, but does not create, write or modify game files. An already installed or restored state may have no action to preview. Respect local script execution policy; if blocked, inspect the script and consult your administrator, rather than disabling policy globally.

3. After reviewing the preview, install using the same command without `-WhatIf`. Keep the original backups.
4. Install the matching regional language ZIP following its own README. Its content contains translation files and bilingual instructions, **not this component**. Add compatible comma-separated culture codes to the existing `AvailableLanguages` entry in `config.txt`, keeping English and other compatible entries. Select one installed full culture with `Language`, for example:

   ```ini
   AvailableLanguages=en, pt-PT, pt-BR, es-ES
   Language=pt-PT
   ```

   This example assumes the relevant translation files actually exist in `Content/Languages`. Preserve any unrelated installed culture codes. The config file is normally in the user's Documents/My Games/Solar2 folder. Use the game's actual configuration location if redirected.

5. Start the disposable copy, test menus/settings and persistence after restart, then verify ordinary two-letter codes still behave as expected. Do not assume successful install means graphical behavior is verified.

## Restore

Close the game and stop updates. First choose English (`Language=en`) in its configuration and remove the full regional codes if no longer used. Review the restore operation:

```powershell
.\Install-Regional-Selector.ps1 -GameDirectory 'C:\Games\Solar2-Testing' -Restore -WhatIf
```

Then execute without `-WhatIf`. Both original backups are checked before restoration. If either assembly has been replaced by an unsupported version, stop; do not force the recipe or overwrite it using an old backup. Use the game distribution's normal restoration process after preserving backups. The installer retains verified backups after a successful restore. Keep them until all expected behavior is confirmed.

If any failure reports that rollback needs manual attention, **do not start the game**. Preserve the backups, assembly files, and any temporary staging files as evidence. The `.rosetta-regional-selector.lock` file prevents concurrent installer sessions; after an abrupt interruption, do not remove a stale lock until you have independently confirmed no installer is running and verified the assembly/backup state. Never guess hashes or modify the recipe to force installation.

## Developing and testing

Keep the source separate from releases and game payloads. Never commit the DLLs, backups, a live game directory, or user configuration. See [VALIDATION.md](VALIDATION.md) for tests and limitations.

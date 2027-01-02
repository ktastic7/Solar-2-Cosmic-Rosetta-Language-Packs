# Regional selector verification

## Source and evidence

- Incoming Portuguese regional and Spanish (Spain) ZIPs supplied identical installer source and recipe bytes.
- The worker's recipe SHA-256 is `13d54ef91ed256730d8271a6288308a2779a4572029122f1588508f31dfebd26`. It is unchanged.
- The supplied originals and modified verification copies were compared using the read-only Python verifier without loading any game assembly: `Power.dll` (one prescribed change) and `Solar2.Core.dll` (two changes) both matched original hashes, byte preconditions, patched hashes, exact supplied modified files, and reverse replay to the original bytes.
- The 12 Python synthetic tests passed, including invalid hashes, invalid byte preconditions, invalid or overlapping offsets, illegal/duplicate filenames, length mismatches, reverse replay and read-only fixture handling.
- The worker had reported game-loader and language reselection checks (including Portuguese regional switching), settings method inspection, and Windows installer/restore/WhatIf/repeat-install checks on copied assemblies. These are prior worker observations of its original installer, not independent gameplay or execution of the hardened source here.

## Hardening after intake

The repository installer retains the original recipe but adds preflight checks for both assemblies and backups, target-name allowlisting, recipe-format and offset validation, refusal of unknown or unsupported input, exclusive backup creation, an installer lock, staged verified per-file replacement, and rollback to the pre-attempt state for known target files. Dry-run checks do not modify files. The installer will refuse unknown states instead of overwriting arbitrary bytes.

## Run the portable tests

From this directory:

```sh
python -m unittest discover -s tests -p "test_*.py" -v
```

Optional independent verification using privately held, trusted matching game files:

```sh
python verify_recipe.py --original-directory /path/to/originals --patched-directory /path/to/patched
```

Omit the patched directory to verify the original and computed expected patched hashes without comparing supplied modified copies. This verifier accesses only two allowlisted ordinary files and writes nothing.

PowerShell was not available in the preparation environment. Consequently the hardened installer itself has **not yet been executed or syntax-checked by a PowerShell parser**. The included Windows synthetic test is expected to execute the real installer against a temporary directory of tiny non-executable fixtures:

```powershell
.\tests\Test-Regional-Selector.ps1
```

This is a next step, not a passed test. Confirm script parsing and test results with Windows PowerShell 5.1 (and supported PowerShell 7 if desired) before testing on a disposable game copy. Extend the synthetic test with an injected write-failure/rollback scenario, file permissions, stale lock recovery and junction/reparse-point handling on the intended filesystem. Never treat fixture or replay success as proof of graphical behavior.

## Required follow-up for regional feature expansion

1. Verify script syntax and run synthetic tests on Windows.
2. Independently test the installer and restore on a disposable known-build copy: no-op preview, unknown DLL hash rejection, two-file install, repeat install, valid mixed-state recovery, restore, repeat restore, missing/tampered backup, interruption/failure and hash recheck. Confirm no third-party file is changed.
3. Confirm configuration retains English, ordinary two-letter language codes, and the installed full culture codes. Test switching among Portuguese (Portugal), Portuguese (Brazil), Spanish (Spain), English and another ordinary pack, plus persistence after restart; check menu labels and content in game.
4. Verify restoration returns both DLLs to their exact originals and ordinary packs still work. Record actual build platform, executable revision, DLL fingerprints, results, and any limitations. Do not ship game assemblies.
5. Add future supported builds via explicit version detection and separately reviewed immutable recipes; never fall back to guessed offsets or weaken exact hash/byte preconditions.

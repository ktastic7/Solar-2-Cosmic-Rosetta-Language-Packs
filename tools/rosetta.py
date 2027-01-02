#!/usr/bin/env python3
"""Validate contributor CSVs and build local, release-ready language ZIPs.

No operation publishes a release or writes to GitHub.
"""
from __future__ import annotations

import argparse
from collections import Counter
import csv
from dataclasses import dataclass
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import shutil
import struct
import sys
from typing import Iterable
import zipfile

REFERENCE_COUNT = 569
REFERENCE_DIGEST = "205badad9ae8a1954f1eb2cc33fdf61bbb16c88d0a42277a8781042a7431ccc3"
MODES = {"direct", "arabic-visual", "bengali-word-atlas", "chinese-font", "indic-word-atlas", "thai-word-atlas", "glyph-font"}
TOKEN = re.compile(r"\{[^{}]+\}|<[^<>]+>")
KEY = re.compile(r"[A-Za-z0-9_]+")
LOCALE = re.compile(r"[A-Za-z]{2,8}(?:-[A-Za-z0-9]{1,8})*")
PREFIX = re.compile(r"Solar2-[A-Za-z0-9]+(?:-[A-Za-z0-9]+)*")
VERSION = re.compile(r"v\d{3}")
ROOT = Path(__file__).resolve().parent.parent
FONT_BYTES_MAX = 100 * 1024 * 1024
REGIONAL_CODES = {"pt-PT": "pt-PT", "es-ES": "es-ES"}
WORD_ATLAS_MODES = {"bengali-word-atlas", "indic-word-atlas", "thai-word-atlas"}


class ValidationError(ValueError):
    """An invalid source, metadata record, or prepared package."""


@dataclass(frozen=True)
class Locale:
    locale: str
    source_path: str
    game_code: str
    build_mode: str
    archive_prefix: str
    current_version: str


def fail(message: str) -> None:
    raise ValidationError(message)


def json_digest(value: object) -> str:
    return hashlib.sha256(json.dumps(value, ensure_ascii=False, separators=(",", ":")).encode("utf-8")).hexdigest()


def sha256(path: Path) -> str:
    with path.open("rb") as f:
        return stream_sha256(f)


def stream_sha256(stream) -> str:
    h = hashlib.sha256()
    while block := stream.read(1024 * 1024):
        h.update(block)
    return h.hexdigest()


def regular_file(root: Path, rel: str) -> Path:
    """Resolve only a regular non-symlink file below the given root."""
    p = PurePosixPath(rel)
    if p.is_absolute() or not p.parts or ".." in p.parts or "\\" in rel:
        fail(f"Unsafe relative path: {rel!r}")
    path = root.resolve()
    for part in p.parts:
        path = path / part
        if path.is_symlink():
            fail(f"Symlinks are not accepted: {path}")
    if not path.is_file() or not path.resolve().is_relative_to(root.resolve()):
        fail(f"Missing or unsafe regular file: {path}")
    return path


def read_json(path: Path) -> object:
    def unique(pairs):
        out = {}
        for key, value in pairs:
            if key in out:
                fail(f"{path}: duplicate JSON key {key!r}")
            out[key] = value
        return out
    try:
        return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=unique)
    except (UnicodeError, json.JSONDecodeError) as e:
        raise ValidationError(f"{path}: invalid UTF-8 JSON: {e}") from e


def read_csv(path: Path, header: list[str]) -> list[list[str]]:
    try:
        with path.open("r", encoding="utf-8", newline="") as f:
            reader = csv.reader(f, strict=True)
            if next(reader, None) != header:
                fail(f"{path}: expected exact header {','.join(header)}")
            result = []
            for row in reader:
                if len(row) != len(header):
                    fail(f"{path}:{reader.line_num}: expected {len(header)} fields")
                for field in row:
                    if any(ord(c) < 32 or 0x7f <= ord(c) < 0xa0 or ord(c) in (0x2028, 0x2029) for c in field):
                        fail(f"{path}:{reader.line_num}: control character or multiline field; use literal \\n")
                result.append(row)
            return result
    except (UnicodeError, csv.Error) as e:
        raise ValidationError(f"{path}: malformed UTF-8 CSV: {e}") from e


def signature(value: str, where: str) -> tuple[Counter, int]:
    tokens = Counter(TOKEN.findall(value))
    if re.search(r"[{}<>]", TOKEN.sub("", value)):
        fail(f"{where}: malformed placeholder or input tag")
    return tokens, value.count(r"\n")


def check_value(key: str, english: str, value: str, where: str, *, allow_pua: bool = False) -> None:
    if value != value.strip():
        fail(f"{where} {key}: unexpected leading/trailing whitespace")
    if english and not value:
        fail(f"{where} {key}: nonempty English string cannot have an empty translation")
    if any(ord(c) < 32 or 0x7f <= ord(c) < 0xa0 or ord(c) in (0x2028, 0x2029) for c in value):
        fail(f"{where} {key}: control character or multiline field; use literal \\n")
    if not allow_pua and any(0xE000 <= ord(c) <= 0xF8FF for c in value):
        fail(f"{where} {key}: editable text must not contain generated private-use glyphs")
    if signature(english, f"English {key}") != signature(value, f"{where} {key}"):
        fail(f"{where} {key}: placeholders, input tags, or literal \\n count changed")


def load_reference(root: Path, registry: dict) -> dict[str, str]:
    if registry.get("reference_count") != REFERENCE_COUNT:
        fail(f"Reference must contain the established {REFERENCE_COUNT} strings")
    if registry.get("reference_path") != "reference/English/STRINGS.csv":
        fail("Unexpected English reference path")
    path = regular_file(root, registry["reference_path"])
    rows = read_csv(path, ["key", "english"])
    if len(rows) != REFERENCE_COUNT:
        fail(f"{path}: expected {REFERENCE_COUNT} reference rows, got {len(rows)}")
    reference: dict[str, str] = {}
    for key, english in rows:
        if not KEY.fullmatch(key) or key in reference:
            fail(f"{path}: invalid/duplicate key {key!r}")
        if english != english.strip():
            fail(f"{path} {key}: unexpected English whitespace")
        signature(english, f"English {key}")
        reference[key] = english
    if json_digest(rows) != REFERENCE_DIGEST:
        fail("English reference keys, order, or values differ from the approved baseline")
    return reference


def check_game_code(entry: Locale) -> None:
    """Keep legacy two-letter codes and allow only the audited regional selectors."""
    if entry.locale in REGIONAL_CODES:
        if entry.game_code != REGIONAL_CODES[entry.locale] or entry.build_mode != "direct":
            fail(f"{entry.locale}: this locale requires its exact regional code and direct text mode")
    elif not re.fullmatch(r"(?!en)[a-z]{2}", entry.game_code):
        fail(f"{entry.locale}: invalid game code")
    if (entry.locale == "th" or entry.game_code == "th" or entry.build_mode == "thai-word-atlas") and (
        entry.locale, entry.game_code, entry.build_mode
    ) != ("th", "th", "thai-word-atlas"):
        fail(f"{entry.locale}: Thai requires the th locale, th game code and thai-word-atlas mode")


def load_registry(root: Path) -> tuple[dict[str, str], list[Locale]]:
    registry = read_json(regular_file(root, "source-registry.json"))
    if not isinstance(registry, dict) or registry.get("schema_version") != 1:
        fail("Invalid source-registry schema_version")
    reference = load_reference(root, registry)
    raw_locales = registry.get("locales")
    if not isinstance(raw_locales, list) or not raw_locales:
        fail("Registry requires a nonempty locales array")
    locales = []
    seen_locales = set()
    seen_prefixes = set()
    fields = set(Locale.__annotations__)
    for raw in raw_locales:
        if not isinstance(raw, dict) or set(raw) != fields or any(not isinstance(v, str) for v in raw.values()):
            fail(f"Invalid locale registry record: {raw!r}")
        entry = Locale(**raw)
        if not LOCALE.fullmatch(entry.locale) or entry.locale.casefold() in seen_locales:
            fail(f"Invalid or duplicate locale {entry.locale!r}")
        if entry.source_path != f"languages/{entry.locale}/TRANSLATIONS.csv":
            fail(f"{entry.locale}: source path must stay inside its locale directory")
        check_game_code(entry)
        if entry.build_mode not in MODES:
            fail(f"{entry.locale}: unknown build mode {entry.build_mode}")
        if not PREFIX.fullmatch(entry.archive_prefix) or entry.archive_prefix.casefold() in seen_prefixes:
            fail(f"{entry.locale}: invalid/duplicate ZIP prefix")
        if not VERSION.fullmatch(entry.current_version):
            fail(f"{entry.locale}: invalid version {entry.current_version}")
        seen_locales.add(entry.locale.casefold())
        seen_prefixes.add(entry.archive_prefix.casefold())
        locales.append(entry)
    return reference, locales


def load_locale(root: Path, entry: Locale, reference: dict[str, str]) -> dict[str, str]:
    path = regular_file(root, entry.source_path)
    rows = read_csv(path, ["key", "english", "translation"])
    translations: dict[str, str] = {}
    for key, english, value in rows:
        if key in translations:
            fail(f"{path}: duplicate string key {key!r}")
        if key not in reference:
            fail(f"{path}: unknown string key {key!r}")
        if english != reference[key]:
            fail(f"{path} {key}: English reference changed")
        check_value(key, english, value, str(path))
        translations[key] = value
    missing = reference.keys() - translations.keys()
    if missing:
        fail(f"{path}: missing keys {', '.join(sorted(missing)[:12])}")
    return {key: translations[key] for key in reference}


def read_instructions(root: Path, entry: Locale, version: str) -> dict[str, bytes]:
    instructions = {}
    for basename in ("INSTALL.txt", "INSTALL.en.txt"):
        path = regular_file(root, f"languages/{entry.locale}/{basename}")
        data = path.read_text(encoding="utf-8")
        # Each maintained document must name its current package version. Update
        # references to that exact current version in the generated ZIP only.
        pattern = re.compile(rf"(?<![A-Za-z0-9]){re.escape(entry.current_version)}(?![0-9])")
        if not data.strip() or not pattern.search(data):
            fail(f"{path}: missing current version {entry.current_version}; update instructions")
        instructions[basename] = pattern.sub(version, data).encode("utf-8")
    return instructions


def original_font_codepoints() -> set[int]:
    path = Path(__file__).with_name("original-font-codepoints.txt")
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != "ef1f40bf642984e1cbfeb215b346f3869b7cb322fc212fb1f1c2f66faaeb8348":
        fail("Original font coverage metadata differs from the approved manifest")
    return {int(n) for n in raw.decode("ascii").strip().split(",")}


def check_direct_coverage(values: dict[str, str], entry: Locale, codepoints: set[int]) -> None:
    for key, value in values.items():
        missing = sorted({ord(c) for c in value} - codepoints)
        if missing:
            fail(f"{entry.locale} {key}: original game fonts lack " + ", ".join(f"U+{cp:04X}" for cp in missing))


def load_all(root: Path) -> tuple[dict[str, str], dict[str, tuple[Locale, dict[str, str]]]]:
    reference, entries = load_registry(root)
    result = {}
    codepoints = original_font_codepoints()
    for entry in entries:
        values = load_locale(root, entry, reference)
        if entry.build_mode == "direct":
            check_direct_coverage(values, entry, codepoints)
        read_instructions(root, entry, entry.current_version)
        result[entry.locale] = (entry, values)
    return reference, result


def encode_game_text(values: dict[str, str]) -> bytes:
    return "".join(f"{key}:\t{value}\r\n" for key, value in values.items()).encode("utf-8")


def read_game_text(path: Path, reference: dict[str, str], *, allow_pua=False) -> dict[str, str]:
    out: dict[str, str] = {}
    for lineno, line in enumerate(path.read_text(encoding="utf-8-sig").splitlines(), 1):
        if not line.strip() or line.startswith("//"):
            continue
        key, delim, value = line.partition(":")
        key = key.strip()
        value = value.strip()
        if not delim or key not in reference or key in out:
            fail(f"{path}:{lineno}: malformed, extra or duplicate game string")
        check_value(key, reference[key], value, str(path), allow_pua=allow_pua)
        out[key] = value
    if out.keys() != reference.keys():
        fail(f"{path}: missing game strings")
    return {key: out[key] for key in reference}


def fresh_output(path: Path) -> None:
    if path.is_symlink() or path.exists():
        fail(f"Choose a fresh output directory: {path}")
    path.mkdir(parents=True, exist_ok=False)


def read_indexed_rows(root: Path, reference: dict[str, str]) -> dict[str, str]:
    out: dict[int, str] = {}
    for i in range(3):
        path = regular_file(root, f"part-{i}.txt")
        for line in path.read_text(encoding="utf-8-sig").splitlines():
            index, sep, value = line.partition("|")
            if not sep or not index.isascii() or not index.isdigit():
                fail(f"{path}: invalid indexed row")
            n = int(index)
            if n in out or not 0 <= n < len(reference):
                fail(f"{path}: duplicate/out-of-range index {n}")
            out[n] = value
    if len(out) != len(reference):
        fail("Indexed rows do not cover every reference key")
    return {key: out[i] for i, key in enumerate(reference)}


def export_worker(output: Path, entry: Locale, values: dict[str, str]) -> None:
    fresh_output(output)
    rows = [f"{i}|{value}\n" for i, value in enumerate(values.values())]
    for i in range(3):
        (output / f"part-{i}.txt").write_text("".join(rows[i*190:(i+1)*190]), encoding="utf-8", newline="\n")
    (output / "worker-export.json").write_text(json.dumps({
        "schema_version": 1,
        "locale": entry.locale,
        "build_mode": entry.build_mode,
        "source_sha256": json_digest(list(values.items())),
        "reference_sha256": REFERENCE_DIGEST,
    }, indent=2) + "\n", encoding="utf-8")
    print(f"Exported {len(values)} indexed logical rows to {output}")


def inspect_xnb(path: Path) -> None:
    size = path.stat().st_size
    if not 10 < size <= FONT_BYTES_MAX:
        fail(f"{path}: invalid XNB size")
    with path.open("rb") as f:
        header = f.read(10)
    if header[:6] != b"XNBd\x05\x00" or struct.unpack("<I", header[6:])[0] != size:
        fail(f"{path}: invalid or unexpected XNB header/length (expected worker's uncompressed XNBd v5)")


def prepared_assets(prepared: Path, entry: Locale, reference: dict[str, str], values: dict[str, str]) -> tuple[dict[str, Path], dict[str, str]]:
    if entry.build_mode == "direct":
        fail("Direct packs do not accept prepared payloads")
    code = entry.game_code
    rel = f"Content/Languages/strung.{code}.txt"
    text = regular_file(prepared, rel)
    actual = read_game_text(text, reference, allow_pua=entry.build_mode in WORD_ATLAS_MODES)
    evidence: dict[str, str] = {}
    if entry.build_mode == "arabic-visual":
        visual = prepared / "Visual-Source"
        if visual.is_symlink() or not visual.is_dir():
            fail("Arabic native script requires Visual-Source/part-0.txt through part-2.txt from the offline worker")
        transformed = read_indexed_rows(visual, reference)
        if {key: value.strip() for key, value in transformed.items()} != actual:
            fail("Arabic native script: generated visual indexed rows differ from game payload")
        if all(values[k] == actual[k] for k in values):
            fail("Arabic native script: unchanged logical text is not a shaped visual payload")
        evidence.update({f"Visual-Source/part-{i}.txt": sha256(regular_file(visual, f"part-{i}.txt")) for i in range(3)})
    elif entry.build_mode in WORD_ATLAS_MODES:
        script_class = {"bn-BD": r"\u0980-\u09FF", "hi": r"\u0900-\u097F", "gu": r"\u0A80-\u0AFF", "th": r"\u0E00-\u0E7F"}.get(entry.locale)
        if not script_class:
            fail("Unsupported word-atlas script")
        map_path = regular_file(prepared, "word-map.json")
        raw = read_json(map_path)
        if not isinstance(raw, dict) or not raw:
            fail("Invalid or empty Word atlas map")
        decode = {}
        seen = set()
        for cp, word in raw.items():
            if not re.fullmatch(r"[EeFf][0-9A-Fa-f]{3}", cp) or not isinstance(word, str):
                fail("Invalid codepoint or value in Word atlas map")
            n = int(cp, 16)
            if not 0xE000 <= n <= 0xF8FF or not word or word in seen or chr(n) in decode:
                fail("Invalid/duplicate Word atlas map entry")
            punctuation = r"\u0964\u0965" if entry.locale != "th" else ""
            if not re.fullmatch(rf"[{punctuation}{script_class}\u200C\u200D]+", word):
                fail("Word atlas map contains an unexpected word")
            decode[chr(n)] = word
            seen.add(word)
        used = set()
        for key, value in actual.items():
            if re.search(rf"[{script_class}]", value):
                fail(f"{key}: word-atlas game output contains unshaped script text")
            for c in value:
                if 0xE000 <= ord(c) <= 0xF8FF:
                    if c not in decode:
                        fail(f"{key}: unmapped word-atlas private-use glyph")
                    used.add(c)
            if "".join(decode.get(c, c) for c in value) != values[key]:
                fail(f"{key}: Word-map decode differs from current logical translation")
        if not used or used != decode.keys():
            fail("Word atlas map contains no required glyphs or unused entries")
        evidence["word-map.json"] = sha256(map_path)
    elif actual != values:
        fail("Font-extended generated strings differ from current logical translation")
    files = {rel: text}
    for size in (10, 12, 14, 30):
        rel = f"Content/Fonts/Venus_{size}.xnb"
        path = regular_file(prepared, rel)
        inspect_xnb(path)
        files[rel] = path
        if entry.build_mode == "thai-word-atlas":
            # The worker exports a glyph inventory per atlas. Require it, cover all
            # encoded characters, and bind it to the maintainer attestation.
            # This is evidence metadata, not a renderer or a full XNB glyph audit.
            inventory_rel = f"Venus_{size}.glyphs.txt"
            inventory = regular_file(prepared, inventory_rel)
            parts = inventory.read_text(encoding="utf-8-sig").strip().split(",")
            if any(not re.fullmatch(r"[0-9]{1,7}", part) for part in parts):
                fail(f"{inventory_rel}: malformed glyph inventory")
            points = [int(part) for part in parts]
            if any(point > 0x10FFFF for point in points) or len(points) != len(set(points)):
                fail(f"{inventory_rel}: invalid or duplicate glyph codepoint")
            required = {ord(c) for value in actual.values() for c in value}
            if not required.issubset(points):
                fail(f"{inventory_rel}: glyph inventory lacks encoded Thai text characters")
            evidence[inventory_rel] = sha256(inventory)
    return files, evidence


def expected_attestation(prepared: Path, entry: Locale, reference: dict[str, str], values: dict[str, str]) -> tuple[dict, dict[str, Path]]:
    files, evidence = prepared_assets(prepared, entry, reference, values)
    return {
        "schema_version": 1,
        "locale": entry.locale,
        "build_mode": entry.build_mode,
        "reference_sha256": REFERENCE_DIGEST,
        "source_sha256": json_digest(list(values.items())),
        "payload_sha256": {path: sha256(file) for path, file in files.items()},
        "evidence_sha256": evidence,
        "maintainer_confirmed_offline_worker_verification": True,
    }, files


def attest_prepared(prepared: Path, entry: Locale, reference: dict[str, str], values: dict[str, str]) -> None:
    attestation, _ = expected_attestation(prepared, entry, reference, values)
    target = prepared / "ROSETTA-PREPARED.json"
    if target.is_symlink():
        fail("Attestation path cannot be a symlink")
    with target.open("x", encoding="utf-8", newline="\n") as f:
        f.write(json.dumps(attestation, indent=2) + "\n")
    print(f"Recorded explicit maintainer attestation: {target}")


def checked_prepared(prepared: Path, entry: Locale, reference: dict[str, str], values: dict[str, str]) -> dict[str, Path]:
    path = regular_file(prepared, "ROSETTA-PREPARED.json")
    attestation, files = expected_attestation(prepared, entry, reference, values)
    if read_json(path) != attestation:
        fail("Prepared payload, source, evidence or attestation differs; rebuild and verify offline before re-attesting")
    return files


def zip_info(name: str) -> zipfile.ZipInfo:
    info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
    info.create_system = 3
    info.external_attr = 0o100644 << 16
    info.compress_type = zipfile.ZIP_DEFLATED
    return info


def archive_filename(prefix: str, version: str) -> str:
    """Return the ASCII release filename used by the source registry."""
    if not PREFIX.fullmatch(prefix) or not VERSION.fullmatch(version):
        fail("Invalid ASCII archive prefix or version")
    return f"{prefix}-{version}.zip"


def create_zip(root: Path, entry: Locale, reference: dict[str, str], values: dict[str, str],
               version: str, output: Path, prepared: Path | None) -> Path:
    check_game_code(entry)
    if not VERSION.fullmatch(version) or int(version[1:]) <= int(entry.current_version[1:]):
        fail(f"{entry.locale}: use version v### newer than published {entry.current_version}")
    if entry.build_mode == "direct":
        if prepared is not None:
            fail("Direct packs do not accept prepared payloads")
        assets: dict[str, Path | bytes] = {
            f"Content/Languages/strung.{entry.game_code}.txt": encode_game_text(values)
        }
    else:
        if prepared is None:
            fail(f"{entry.locale}: requires verified offline --prepared payload; logical rows cannot be packed directly")
        assets = checked_prepared(prepared, entry, reference, values)
    assets.update(read_instructions(root, entry, version))
    output.mkdir(parents=True, exist_ok=True)
    target = output / archive_filename(entry.archive_prefix, version)
    expected = {name: sha256(val) if isinstance(val, Path) else hashlib.sha256(val).hexdigest()
                for name, val in assets.items()}
    # Exclusive creation prevents replacing a previously built or published package.
    with target.open("xb") as raw:
        try:
            with zipfile.ZipFile(raw, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as z:
                for name, val in sorted(assets.items()):
                    info = zip_info(name)
                    if isinstance(val, Path):
                        with val.open("rb") as src, z.open(info, "w") as dst:
                            shutil.copyfileobj(src, dst, 1024 * 1024)
                    else:
                        z.writestr(info, val, compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)
            with zipfile.ZipFile(target, "r") as z:
                if set(z.namelist()) != set(expected) or len(z.namelist()) != len(expected):
                    fail("Unexpected ZIP entries")
                for name, digest in expected.items():
                    with z.open(name) as src:
                        if stream_sha256(src) != digest:
                            fail(f"Invalid ZIP content hash: {name}")
        except BaseException:
            raw.close()
            target.unlink(missing_ok=True)
            raise
    print(f"Built {target} (SHA256 {sha256(target)})")
    return target


def main(argv: Iterable[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=ROOT, help="repository root (defaults to script location)")
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("validate", help="validate all translation CSVs")
    export = commands.add_parser("export-worker", help="export indexed logical rows for the offline worker")
    export.add_argument("--locale", required=True)
    export.add_argument("--output", required=True, type=Path)
    attest = commands.add_parser("attest-prepared", help="check prepared font payload and record explicit local maintainer confirmation")
    attest.add_argument("--locale", required=True)
    attest.add_argument("--prepared", type=Path, required=True)
    attest.add_argument("--confirm-worker-verification", action="store_true")
    build = commands.add_parser("build", help="produce an installable ZIP locally")
    build.add_argument("--locale", required=True)
    build.add_argument("--version", required=True)
    build.add_argument("--output", required=True, type=Path)
    build.add_argument("--prepared", type=Path)
    args = parser.parse_args(argv)
    try:
        reference, entries = load_all(args.root)
        if args.command == "validate":
            print(f"PASS {len(entries)} locales, {len(reference)} reference strings each")
        else:
            if args.locale not in entries:
                fail(f"Unknown locale {args.locale!r}")
            entry, values = entries[args.locale]
            if args.command == "export-worker":
                export_worker(args.output, entry, values)
            elif args.command == "attest-prepared":
                if not args.confirm_worker_verification:
                    fail("Offline Windows worker/load/font verification must be performed by the maintainer before confirmation")
                attest_prepared(args.prepared, entry, reference, values)
            else:
                create_zip(args.root, entry, reference, values, args.version, args.output, args.prepared)
    except (ValidationError, OSError, UnicodeError, zipfile.BadZipFile) as e:
        print(f"ERROR: {e}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())

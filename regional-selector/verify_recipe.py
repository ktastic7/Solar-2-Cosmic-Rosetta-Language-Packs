#!/usr/bin/env python3
"""Read-only independent verification of a regional selector recipe.

Reads only the two allowlisted assembly files. Uses no game code, subprocesses,
installation, or network. Supply known original and (optionally) patched
directories. Nothing is written or distributed by this utility.
"""
import argparse
import hashlib
import json
import re
from pathlib import Path

TARGETS = {"Power.dll", "Solar2.Core.dll"}
HEX = re.compile(r"(?:[0-9A-Fa-f]{2})+")
HASH = re.compile(r"[0-9A-Fa-f]{64}")


def sha(data):
    return hashlib.sha256(data).hexdigest().upper()


def validated_recipe(recipe):
    if not isinstance(recipe, list) or len(recipe) != 2:
        raise ValueError("Expected exactly two assembly records")
    names = set()
    for entry in recipe:
        name = entry["File"]
        if name not in TARGETS or name in names:
            raise ValueError("Unexpected or duplicate assembly target")
        names.add(name)
        orig, patched = entry["OriginalSHA256"], entry["PatchedSHA256"]
        if not HASH.fullmatch(orig) or not HASH.fullmatch(patched) or orig.upper() == patched.upper():
            raise ValueError("Invalid or identical hashes")
        changes = entry["Changes"]
        if not isinstance(changes, list) or not changes:
            raise ValueError("Missing changes")
        for c in changes:
            if type(c["Offset"]) is not int or c["Offset"] < 0:
                raise ValueError("Invalid offset")
            if not HEX.fullmatch(c["Before"]) or not HEX.fullmatch(c["After"]):
                raise ValueError("Invalid hex")
        end = 0
        for c in sorted(changes, key=lambda c: c["Offset"]):
            before, after = bytes.fromhex(c["Before"]), bytes.fromhex(c["After"])
            offset = c["Offset"]
            if len(before) != len(after) or before == after or offset < end or offset + len(before) > 2**31 - 1:
                raise ValueError("Invalid or overlapping patch")
            end = offset + len(before)
    return recipe


def replay(data, entry, reverse=False):
    source, dest = ("PatchedSHA256", "OriginalSHA256") if reverse else ("OriginalSHA256", "PatchedSHA256")
    before, after = ("After", "Before") if reverse else ("Before", "After")
    if sha(data) != entry[source].upper():
        raise ValueError("Input assembly hash mismatch")
    output = bytearray(data)
    for c in entry["Changes"]:
        left, right = bytes.fromhex(c[before]), bytes.fromhex(c[after])
        offset = c["Offset"]
        if offset + len(left) > len(output) or output[offset:offset + len(left)] != left:
            raise ValueError("Byte precondition failed")
        output[offset:offset + len(left)] = right
    if sha(output) != entry[dest].upper():
        raise ValueError("Output assembly hash mismatch")
    return bytes(output)


def ordinary_file(directory, filename):
    path = directory / filename
    if path.is_symlink() or not path.is_file():
        raise ValueError(f"Missing original or unsafe file: {path}")
    return path.read_bytes()


def verify(recipe, original_dir, patched_dir=None):
    result = {}
    for entry in validated_recipe(recipe):
        name = entry["File"]
        original = ordinary_file(original_dir, name)
        patched = replay(original, entry)
        if replay(patched, entry, reverse=True) != original:
            raise ValueError("Round-trip mismatch")
        if patched_dir is not None and ordinary_file(patched_dir, name) != patched:
            raise ValueError("Patched fixture does not match replay")
        result[name] = len(entry["Changes"])
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--recipe", type=Path, default=Path(__file__).with_name("selector-patch.json"))
    parser.add_argument("--original-directory", type=Path, required=True)
    parser.add_argument("--patched-directory", type=Path)
    args = parser.parse_args()
    try:
        recipe = json.loads(args.recipe.read_text(encoding="utf-8-sig"))
        for filename, n in verify(recipe, args.original_directory, args.patched_directory).items():
            print(f"PASS {filename}: {n} changes, exact output hash and reverse replay")
    except (OSError, ValueError, KeyError, TypeError) as error:
        parser.exit(1, f"Verification error: {error}\n")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Verify release-name metadata against unchanged historical repository ZIPs."""
import argparse
import hashlib
import json
from pathlib import Path


def verify(root: Path, tag: str) -> None:
    if tag not in {"v0.1.0", "v0.2.0"}:
        raise ValueError("Expected a historical release tag")
    directory = root / "releases" / tag
    manifest = json.loads((directory / "manifest.json").read_text(encoding="utf-8"))
    sums = {}
    for line in (directory / "SHA256SUMS.txt").read_text(encoding="utf-8").splitlines():
        digest, name = line.split(maxsplit=1)
        if name in sums:
            raise ValueError(f"Duplicate checksum: {name}")
        sums[name] = digest
    expected = {}
    for package in manifest["packages"]:
        name = package["archive"]
        original = package["repository_archive"]
        if Path(name).name != name or Path(original).name != original or name in expected:
            raise ValueError(f"Invalid archive name: {name}")
        digest = hashlib.sha256((directory / original).read_bytes()).hexdigest()
        if digest != package["sha256"]:
            raise ValueError(f"Checksum mismatch: {original}")
        expected[name] = digest
        if "download_url" in package and not package["download_url"].endswith("/" + name):
            raise ValueError(f"URL mismatch: {name}")
    if sums != expected:
        raise ValueError("Release checksum list differs from manifest")
    print(f"PASS {tag}: {len(expected)} historical ZIPs and release names")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("tag", choices=["v0.1.0", "v0.2.0"])
    args = parser.parse_args()
    verify(Path(__file__).resolve().parent.parent, args.tag)

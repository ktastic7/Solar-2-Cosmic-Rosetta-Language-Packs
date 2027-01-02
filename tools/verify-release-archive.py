#!/usr/bin/env python3
"""Verify historical repository ZIPs or downloaded release-only assets."""
import argparse
import hashlib
import json
import re
import zipfile
from pathlib import Path


def verify(root: Path, tag: str, assets_dir: Path | None = None) -> None:
    historical = tag in {"v0.1.0", "v0.2.0"}
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError("Expected a semantic version release tag")
    if not historical and assets_dir is None:
        raise ValueError("Release-only assets require --assets-dir")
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
        original = name if assets_dir is not None else package["repository_archive"]
        if Path(name).name != name or Path(original).name != original or name in expected:
            raise ValueError(f"Invalid archive name: {name}")
        archive_path = (assets_dir if assets_dir is not None else directory) / original
        digest = hashlib.sha256(archive_path.read_bytes()).hexdigest()
        if "bytes" in package and archive_path.stat().st_size != package["bytes"]:
            raise ValueError(f"Size mismatch: {original}")
        if not historical:
            # Release-only archives follow the exact pack-member contract. In
            # particular, regional selectors are separate repository source.
            code = package["game_code"]
            locale = package["locale"]
            regional = {"pt-PT", "es-ES"}
            if locale in regional:
                if code != locale or package["replaces_fonts"]:
                    raise ValueError(f"Invalid regional pack metadata: {name}")
            elif not re.fullmatch(r"(?!en)[a-z]{2}", code):
                raise ValueError(f"Invalid game code: {name}")
            members = {f"Content/Languages/strung.{code}.txt", "INSTALL.txt", "INSTALL.en.txt"}
            if package["replaces_fonts"]:
                members.update(f"Content/Fonts/Venus_{n}.xnb" for n in (10, 12, 14, 30))
            with zipfile.ZipFile(archive_path) as z:
                if set(z.namelist()) != members or len(z.namelist()) != len(members):
                    raise ValueError(f"Unexpected/duplicate ZIP members: {name}")
                if z.testzip() is not None:
                    raise ValueError(f"Corrupt ZIP member: {name}")
                for doc in ("INSTALL.txt", "INSTALL.en.txt"):
                    instructions = z.read(doc).decode("utf-8")
                    if not instructions.strip() or package["version"] not in instructions:
                        raise ValueError(f"Missing or stale installation instructions: {name}/{doc}")
        if digest != package["sha256"]:
            raise ValueError(f"Checksum mismatch: {original}")
        expected[name] = digest
        if "download_url" in package and not package["download_url"].endswith("/" + name):
            raise ValueError(f"URL mismatch: {name}")
    if sums != expected:
        raise ValueError("Release checksum list differs from manifest")
    if assets_dir is not None:
        supplied_zips = {path.name for path in assets_dir.iterdir() if path.is_file() and path.suffix.lower() == ".zip"}
        if supplied_zips != set(expected):
            raise ValueError("Release ZIP inventory differs from manifest")
    print(f"PASS {tag}: {len(expected)} ZIPs and release names")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("tag")
    parser.add_argument("--assets-dir", type=Path, help="directory of downloaded/built release assets")
    args = parser.parse_args()
    verify(Path(__file__).resolve().parent.parent, args.tag, args.assets_dir)

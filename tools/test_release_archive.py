"""Regression tests for local release ZIP manifest verification."""
import hashlib
import importlib.util
import json
from pathlib import Path
import tempfile
import unittest
import zipfile

spec = importlib.util.spec_from_file_location("release_archive", Path(__file__).with_name("verify-release-archive.py"))
release_archive = importlib.util.module_from_spec(spec)
spec.loader.exec_module(release_archive)


class ReleaseArchiveTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.tag = "v0.4.0"
        self.metadata = self.root / "releases" / self.tag
        self.metadata.mkdir(parents=True)
        self.assets = self.root / "dist"
        self.assets.mkdir()
        self.name = "Solar2-Test-v001.zip"
        self.members = {
            "Content/Languages/strung.pt-PT.txt": "key:\tTeste",
            "INSTALL.txt": "Instalação v001",
            "INSTALL.en.txt": "Installation v001",
        }

    def build(self, members=None, **fields):
        path = self.assets / self.name
        with zipfile.ZipFile(path, "w") as z:
            for name, data in (self.members if members is None else members).items():
                z.writestr(name, data)
        digest = hashlib.sha256(path.read_bytes()).hexdigest()
        package = {"archive": self.name, "version": "v001", "locale": "pt-PT", "game_code": "pt-PT",
                   "replaces_fonts": False, "bytes": path.stat().st_size, "sha256": digest,
                   "download_url": f"https://example.com/{self.tag}/{self.name}"}
        package.update(fields)
        (self.metadata / "manifest.json").write_text(json.dumps({"packages": [package]}), encoding="utf-8")
        (self.metadata / "SHA256SUMS.txt").write_text(f"{digest}  {self.name}\n", encoding="utf-8")

    def test_regional_assets(self):
        self.build()
        release_archive.verify(self.root, self.tag, self.assets)

    def test_selector_excluded(self):
        self.build({**self.members, "Install-Regional-Selector.ps1": "dummy"})
        with self.assertRaisesRegex(ValueError, "Unexpected"):
            release_archive.verify(self.root, self.tag, self.assets)
        self.build()
        (self.assets / "selector.zip").write_bytes(b"dummy")
        with self.assertRaisesRegex(ValueError, "inventory"):
            release_archive.verify(self.root, self.tag, self.assets)

    def test_bad_metadata_or_docs(self):
        self.build(game_code="pt")
        with self.assertRaisesRegex(ValueError, "regional"):
            release_archive.verify(self.root, self.tag, self.assets)
        self.build({**self.members, "INSTALL.en.txt": "Installation v000"})
        with self.assertRaisesRegex(ValueError, "stale"):
            release_archive.verify(self.root, self.tag, self.assets)
        self.build(sha256="bad")
        with self.assertRaisesRegex(ValueError, "Checksum"):
            release_archive.verify(self.root, self.tag, self.assets)


if __name__ == "__main__":
    unittest.main()

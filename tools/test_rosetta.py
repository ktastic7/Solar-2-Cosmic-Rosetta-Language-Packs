"""Pure standard-library tests: no game files, Windows, or credentials needed."""
from pathlib import Path
import csv
from dataclasses import replace
import struct
import tempfile
import unittest
import zipfile

import rosetta as r


class NamingTests(unittest.TestCase):
    def test_ascii_release_filename(self):
        self.assertEqual(r.archive_filename("Solar2-Russkiy", "v002"), "Solar2-Russkiy-v002.zip")
        for prefix, version in [("Solar2-Русский", "v002"), ("Solar2-Russkiy", "../v002")]:
            with self.assertRaises(r.ValidationError):
                r.archive_filename(prefix, version)


class ValueTests(unittest.TestCase):
    def test_tokens_reordering_and_blank_reference(self):
        r.check_value("key", r"{0} <A> \n", r"<A> {0} \n", "test")
        r.check_value("key", "", "", "test")
        r.check_value("key", "", "intentional translation", "test")

    def test_bad_value(self):
        variants = (
            "{1} <A> " + r"\n", "{0} <B> " + r"\n", "{0} <A>", "{0} <A> " + r"\n\n",
            "{0} <A> " + r"\n" + " ", "{0} <A>\n", "{0} <A>\u2028",
            "{0} <A> " + r"\n" + "\ue000", "{0} <A> " + r"\n" + " {", "",
        )
        for value in variants:
            with self.subTest(value=value), self.assertRaises(r.ValidationError):
                r.check_value("key", r"{0} <A> \n", value, "test")

    def test_direct_font_coverage(self):
        entry = r.Locale("es-MX", "languages/es-MX/TRANSLATIONS.csv", "es", "direct", "Solar2-Test", "v001")
        r.check_direct_coverage({"key": "ñ"}, entry, r.original_font_codepoints())
        with self.assertRaisesRegex(r.ValidationError, r"U\+1F600"):
            r.check_direct_coverage({"key": "😀"}, entry, r.original_font_codepoints())


class SourceTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.entry = r.Locale("es-MX", "languages/es-MX/TRANSLATIONS.csv", "es", "direct", "Solar2-Test", "v001")
        self.reference = {"key": "English {0}", "blank": ""}
        self.csv = self.root / self.entry.source_path
        self.csv.parent.mkdir(parents=True)
        self.rows = [["key", "English {0}", "Spanish {0}"], ["blank", "", ""]]

    def write(self, rows):
        with self.csv.open("w", encoding="utf-8", newline="") as f:
            writer = csv.writer(f)
            writer.writerow(["key", "english", "translation"])
            writer.writerows(rows)

    def test_valid(self):
        self.write(self.rows[::-1])
        self.assertEqual(r.load_locale(self.root, self.entry, self.reference), {"key": "Spanish {0}", "blank": ""})

    def test_invalid_rows(self):
        for rows, expected in [
            (self.rows + [self.rows[0]], "duplicate"),
            (self.rows[:1], "missing"),
            (self.rows + [["extra", "A", "B"]], "unknown"),
            ([["key", "Changed {0}", "Spanish {0}"], self.rows[1]], "English reference changed"),
            ([["key", "English {0}", "Spanish {0}\nMore"], self.rows[1]], "control character"),
            ([["key", "English {0}", "Spanish {0}", "extra"], self.rows[1]], "expected 3 fields"),
        ]:
            with self.subTest(expected=expected):
                self.write(rows)
                with self.assertRaisesRegex(r.ValidationError, expected):
                    r.load_locale(self.root, self.entry, self.reference)

    def test_unsafe_path(self):
        with self.assertRaisesRegex(r.ValidationError, "Unsafe"):
            r.regular_file(self.root, "../escape.txt")

    def test_deterministic_direct_build(self):
        self.write(self.rows)
        for suffix in ("INSTALL.txt", "INSTALL.en.txt"):
            (self.csv.parent / suffix).write_text("Solar 2 v001\n", encoding="utf-8")
        values = r.load_locale(self.root, self.entry, self.reference)
        args = (self.root, self.entry, self.reference, values, "v002")
        a = r.create_zip(*args, self.root / "out1", None)
        b = r.create_zip(*args, self.root / "out2", None)
        self.assertEqual(r.sha256(a), r.sha256(b))
        with zipfile.ZipFile(a) as z:
            self.assertEqual(set(z.namelist()), {"Content/Languages/strung.es.txt", "INSTALL.txt", "INSTALL.en.txt"})
            self.assertEqual(z.read("INSTALL.txt"), b"Solar 2 v002\n")
            self.assertEqual(z.read("Content/Languages/strung.es.txt"), b"key:\tSpanish {0}\r\nblank:\t\r\n")
        with self.assertRaisesRegex(r.ValidationError, "newer"):
            r.create_zip(self.root, self.entry, self.reference, values, "v001", self.root / "out", None)
        with self.assertRaisesRegex(r.ValidationError, "do not accept"):
            r.create_zip(*args, self.root / "out3", self.root / "payload")
        with self.assertRaises(FileExistsError):
            r.create_zip(*args, self.root / "out1", None)

    def test_regional_codes_and_separate_selector(self):
        for locale in ("pt-PT", "es-ES"):
            entry = replace(self.entry, locale=locale, game_code=locale,
                            source_path=f"languages/{locale}/TRANSLATIONS.csv")
            r.check_game_code(entry)
            with self.assertRaises(r.ValidationError):
                r.check_game_code(replace(entry, game_code=locale[:2]))
            with self.assertRaises(r.ValidationError):
                r.check_game_code(replace(entry, build_mode="glyph-font"))
            directory = self.root / "languages" / locale
            directory.mkdir()
            for suffix in ("INSTALL.txt", "INSTALL.en.txt"):
                (directory / suffix).write_text("Solar 2 v001", encoding="utf-8")
            selector = self.root / "regional-selector"
            selector.mkdir(exist_ok=True)
            (selector / "Install-Regional-Selector.ps1").write_text("# dummy", encoding="utf-8")
            archive = r.create_zip(self.root, entry, self.reference, {"key": "Test {0}", "blank": ""},
                                   "v002", self.root / locale, None)
            with zipfile.ZipFile(archive) as z:
                self.assertEqual(set(z.namelist()), {f"Content/Languages/strung.{locale}.txt",
                                                    "INSTALL.txt", "INSTALL.en.txt"})
            for bad in ("../pt-PT", "pt-br", "en", "ES-es", locale+"-x"):
                with self.assertRaises(r.ValidationError):
                    r.check_game_code(replace(entry, game_code=bad))
        with self.assertRaises(r.ValidationError):
            r.check_game_code(replace(self.entry, game_code="pt-PT"))
        r.check_game_code(replace(self.entry, locale="pt-BR", game_code="pt"))
        for example in (replace(self.entry, locale="th", game_code="th"),
                        replace(self.entry, game_code="th"),
                        replace(self.entry, build_mode="thai-word-atlas")):
            with self.assertRaises(r.ValidationError):
                r.check_game_code(example)

    def test_prepared_font_modes_fail_closed(self):
        entry = r.Locale("zh-Hans", "languages/zh-Hans/TRANSLATIONS.csv", "zh", "chinese-font", "Solar2-Zh", "v001")
        values = {"key": "示例 {0}", "blank": ""}
        with self.assertRaisesRegex(r.ValidationError, "requires verified offline"):
            r.create_zip(self.root, entry, self.reference, values, "v002", self.root / "out", None)
        with self.assertRaisesRegex(r.ValidationError, "Missing"):
            r.checked_prepared(self.root, entry, self.reference, values)

    def test_xnb_headers(self):
        font = self.root / "font.xnb"
        font.write_bytes(b"XNBd\x05\x00" + struct.pack("<I", 11) + b"a")
        r.inspect_xnb(font)
        font.write_bytes(b"XNBd\x05\x00" + struct.pack("<I", 12) + b"a")
        with self.assertRaisesRegex(r.ValidationError, "header/length"):
            r.inspect_xnb(font)


if __name__ == "__main__":
    unittest.main()

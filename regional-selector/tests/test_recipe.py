import copy
import json
from pathlib import Path
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from verify_recipe import replay, sha, validated_recipe, verify


def fixtures():
    recipe = []
    originals = {}
    patched = {}
    for name, original in (("Power.dll", b"abcdef"), ("Solar2.Core.dll", b"uvwxyz")):
        changed = original[:1] + b"!" + original[2:]
        originals[name] = original
        patched[name] = changed
        recipe.append({"File": name, "OriginalSHA256": sha(original), "PatchedSHA256": sha(changed),
                       "Changes": [{"Offset": 1, "Before": original[1:2].hex(), "After": "21"}]})
    return recipe, originals, patched


class RecipeTest(unittest.TestCase):
    def setUp(self):
        self.recipe, self.original, self.patched = fixtures()

    def test_accepted_recipe_metadata(self):
        p = Path(__file__).resolve().parents[1] / "selector-patch.json"
        accepted = validated_recipe(json.loads(p.read_text(encoding="utf-8-sig")))
        self.assertEqual({e["File"]: len(e["Changes"]) for e in accepted}, {"Power.dll": 1, "Solar2.Core.dll": 2})

    def test_roundtrip(self):
        for entry in validated_recipe(self.recipe):
            name = entry["File"]
            self.assertEqual(replay(self.original[name], entry), self.patched[name])
            self.assertEqual(replay(self.patched[name], entry, reverse=True), self.original[name])

    def test_wrong_version(self):
        with self.assertRaisesRegex(ValueError, "Input"):
            replay(b"unknown game data", self.recipe[0])

    def test_bad_after_hash(self):
        entry = copy.deepcopy(self.recipe[0])
        entry["PatchedSHA256"] = "A" * 64
        with self.assertRaisesRegex(ValueError, "Output"):
            replay(self.original[entry["File"]], entry)

    def test_bad_byte_precondition(self):
        entry = copy.deepcopy(self.recipe[0])
        entry["Changes"][0]["Before"] = "00"
        with self.assertRaisesRegex(ValueError, "precondition"):
            replay(self.original[entry["File"]], entry)

    def test_out_of_range(self):
        entry = copy.deepcopy(self.recipe[0])
        entry["Changes"][0]["Offset"] = 999
        with self.assertRaisesRegex(ValueError, "precondition"):
            replay(self.original[entry["File"]], entry)

    def test_reject_unapproved_target(self):
        self.recipe[0]["File"] = "../unsafe.dll"
        with self.assertRaises(ValueError):
            validated_recipe(self.recipe)

    def test_reject_duplicate_target(self):
        self.recipe[0]["File"] = self.recipe[1]["File"]
        with self.assertRaises(ValueError):
            validated_recipe(self.recipe)

    def test_reject_overlap(self):
        self.recipe[0]["Changes"].append(self.recipe[0]["Changes"][0].copy())
        with self.assertRaises(ValueError):
            validated_recipe(self.recipe)

    def test_reject_unequal_length(self):
        self.recipe[0]["Changes"][0]["After"] = "0000"
        with self.assertRaises(ValueError):
            validated_recipe(self.recipe)

    def test_reject_negative_offset(self):
        self.recipe[0]["Changes"][0]["Offset"] = -1
        with self.assertRaises(ValueError):
            validated_recipe(self.recipe)

    def test_fixture_readonly(self):
        with tempfile.TemporaryDirectory() as td:
            orig, dest = Path(td) / "original", Path(td) / "patched"
            orig.mkdir()
            dest.mkdir()
            for p, data in ((orig, self.original), (dest, self.patched)):
                for name, content in data.items():
                    (p / name).write_bytes(content)
            self.assertEqual(len(verify(self.recipe, orig, dest)), 2)
            for p, data in ((orig, self.original), (dest, self.patched)):
                for name, content in data.items():
                    self.assertEqual((p / name).read_bytes(), content)
            (dest / "Power.dll").write_bytes(b"tampered")
            with self.assertRaisesRegex(ValueError, "fixture"):
                verify(self.recipe, orig, dest)


if __name__ == "__main__":
    unittest.main()

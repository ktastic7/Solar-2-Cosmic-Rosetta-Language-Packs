"""Synthetic package gates for expanded glyph/Indic modes; no Windows assets required."""
import json
from pathlib import Path
import tempfile
import unittest
import rosetta as r

class PreparedTests(unittest.TestCase):
    def case(self, locale, mode, logical, game, mapping=None):
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp)
            lang=root/'Content/Languages'
            lang.mkdir(parents=True)
            code=locale[:2]
            (lang/f'strung.{code}.txt').write_text(f'key:\t{game}\n',encoding='utf-8')
            fonts=root/'Content/Fonts'; fonts.mkdir()
            for n in (10,12,14,30):
                (fonts/f'Venus_{n}.xnb').write_bytes(b'XNBd\x05\x00\x0b\x00\x00\x00a')
            if mapping is not None:
                (root/'word-map.json').write_text(json.dumps(mapping),encoding='utf-8')
            entry=r.Locale(locale,f'languages/{locale}/TRANSLATIONS.csv',code,mode,'Solar2-Test','v001')
            reference={'key':'Test'};values={'key':logical}
            files,_=r.prepared_assets(root,entry,reference,values)
            self.assertEqual(len(files),5)
            r.attest_prepared(root,entry,reference,values)
            self.assertEqual(len(r.checked_prepared(root,entry,reference,values)),5)
            with self.assertRaises(r.ValidationError):
                r.checked_prepared(root,entry,reference,{'key':logical+'x'})
            if mapping is not None:
                for bad in ({'E001':logical},{'E000':'abc'},{'E000':logical,'E001':logical+'\u0964'}):
                    (root/'word-map.json').write_text(json.dumps(bad),encoding='utf-8')
                    with self.assertRaises(r.ValidationError):
                        r.prepared_assets(root,entry,reference,values)
    def test_glyph_font(self):
        self.case('ja','glyph-font','日本語','日本語')
    def test_hindi_word_atlas(self):
        self.case('hi','indic-word-atlas','हिन्दी','\ue000',{'E000':'हिन्दी'})
    def test_gujarati_word_atlas(self):
        self.case('gu','indic-word-atlas','ગુજરાતી','\ue000',{'E000':'ગુજરાતી'})

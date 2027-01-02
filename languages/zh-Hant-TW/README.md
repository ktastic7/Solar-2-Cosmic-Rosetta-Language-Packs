# Solar 2 — 繁體中文（臺灣）

Solar 2 繁體中文（臺灣）語言包提供遊戲選單、操作提示、任務說明與其他遊戲文字的繁體中文翻譯。這是 Cosmic Rosetta 社群製作的非官方預覽版本，讓已擁有 Solar 2 的玩家能以繁體中文體驗遊戲。

**繁體中文（臺灣） · v001 · `zh`**

- [![Solar2-Fanti-Zhongwen-Taiwan-v001.zip — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.3.0/Solar2-Fanti-Zhongwen-Taiwan-v001.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Fanti-Zhongwen-Taiwan-v001.zip)
- [INSTALL.txt](INSTALL.txt) · [Installation (English)](INSTALL.en.txt)
- [TRANSLATIONS.csv](TRANSLATIONS.csv)

## INSTALL.txt

Solar 2: Cosmic Rosetta — 繁體中文（臺灣）v001
安裝說明

本語言包是供既有 Solar 2 遊戲使用的非官方翻譯，並非獨立遊戲。專案擁有者已測試部分多語言組合，但尚未驗證所有組合及完整遊戲畫面。本語言包會更換字型。

1. 完全關閉 Solar 2。備份 Documents/My Games/Solar2 下的 config.txt（若文件資料夾已重新導向，請尋找原有檔案）、既有的 Content/Languages/strung.zh.txt（如有），以及四個原始字型 Content/Fonts/Venus_10.xnb、Venus_12.xnb、Venus_14.xnb、Venus_30.xnb。保留真正的原始字型備份。
2. 將 ZIP 解壓縮到暫存資料夾。把 Content 資料夾合併至遊戲安裝目錄中 Solar2.exe 所在的位置，保留原始英文檔 Content/Languages/strung.en.txt。
3. 開啟既有 config.txt，在 AvailableLanguages 這一行加上 zh。以逗號分隔語言代碼，例如已安裝英文、法文與德文時：AvailableLanguages=en, fr, de, zh。保留 en 與其他已安裝的代碼；不要加入尚未安裝的語言或新增重複的設定行。
4. 啟動遊戲，在設定中選擇語言並套用；如有需要，先關閉遊戲，再將既有 Language 設為 Language=zh，儲存並重新啟動。

相容性：繁體中文和簡體中文均使用 zh 及 strung.zh.txt，不能同時安裝兩種中文版本。切換時請先備份現有中文檔案與復原原始四個字型。不同自訂字型包會覆寫同一批檔案，請勿混合使用未驗證的自訂字型包。

移除：關閉遊戲。若原先有 strung.zh.txt，請從備份還原，否則僅移除本包安裝的該檔案。將 Language 設為 Language=en，僅在不再使用 zh 時，將 zh 從 AvailableLanguages 移除。保留英文及其他代碼。還原四個原始 Venus 字型；如要切換至另一中文版本，依該包的說明重新安裝其字型和語言檔。

https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs


歡迎繁體中文母語玩家，以及熟悉中文與英文的雙語玩家透過 GitHub 貢獻翻譯、核對原文、提出用語修正，或回報缺字、文字截斷與顯示問題。 [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [GitHub pull requests](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/pulls) · [CONTRIBUTING.md](../../CONTRIBUTING.md)

# Solar 2 — 日本語

Solar 2 日本語化パッチは、宇宙を舞台としたゲーム Solar 2 のメニュー、ミッション、天体やオブジェクトの名称、インターフェースなどを日本語で楽しむためのコミュニティ翻訳です。Cosmic Rosetta の非公式プレビュー版で、すでに Solar 2 をお持ちの方向けです。日本語表示用フォントを含みますが、一部の画面では文字の欠けやレイアウトの問題が残る可能性があります。

**日本語 · v001 · `ja`**

- [![Solar2-Nihongo-v001.zip — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.3.0/Solar2-Nihongo-v001.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Nihongo-v001.zip)
- [INSTALL.txt](INSTALL.txt) · [Installation (English)](INSTALL.en.txt)
- [TRANSLATIONS.csv](TRANSLATIONS.csv)

## INSTALL.txt

Solar 2: Cosmic Rosetta — 日本語 v001

Solar 2: Cosmic Rosetta — 日本語化パッチ
インストール手順

本パッチはすでにインストールされている Solar 2 用の非公式コミュニティ翻訳であり、ゲーム本体ではありません。Windows 向けに作成されています。プロジェクトの管理者は一部の組み合わせで動作を確認していますが、すべてのバージョン、環境、画面、言語の組み合わせが検証済みというわけではありません。

1. Solar 2 を完全に終了してください。Documents/My Games/Solar2 にある config.txt（ドキュメントフォルダーが変更されている場合は実際のファイルを探してください）と、既存の Content/Languages/strung.ja.txt があればそれをバックアップします。さらに Content/Fonts/Venus_10.xnb、Venus_12.xnb、Venus_14.xnb、Venus_30.xnb のオリジナル4ファイルもバックアップしてください。別のカスタムフォントを導入済みなら先に元のフォントへ戻してください。
2. ZIP を展開し、Content フォルダーを Solar2.exe のあるゲームのインストール先の Content フォルダーに統合します。オリジナルの Content/Languages/strung.en.txt は削除しないでください。
3. 既存の config.txt を開き、AvailableLanguages の行に ja を半角コンマで区切って追加します。例：
AvailableLanguages=en, ja
フランス語とドイツ語も導入済みの場合：
AvailableLanguages=en, fr, de, ja
インストール済みの言語コードだけを記載し、en と他の既存のコードを残してください。AvailableLanguages の行を重複させないでください。
4. Solar 2 を起動し、設定から日本語を選択して適用します。必要な場合はゲームを終了し、既存の Language の行を Language=ja に変更して保存し、再起動してください。
5. メニュー、会話、ミッション、インターフェースの表示を確認してください。Venus フォントは全言語で共有されます。異なるカスタムフォントを使用するパッチの併用は保証されていません。フォントを置き換える別の言語パッチに切り替える場合は、先にオリジナルのフォントを復元してください。

アンインストール
ゲームを終了し、既存の Language の行を Language=en に変更してください。日本語を使わなくなった場合に限り、AvailableLanguages から ja を削除し、en と他のコードは残します。導入した Content/Languages/strung.ja.txt だけを削除するか、以前のファイルをバックアップから復元してください。4つの Venus フォントをオリジナルのファイルに戻します。必要に応じて設定も復元してからゲームを再起動してください。

翻訳や表示の不具合を報告する際は、パッチとゲームのバージョン、動作環境、不具合の発生箇所、可能ならスクリーンショットを添えてください：
https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs


日本語を母語とする方や、日本語と英語の両方に詳しい方を歓迎します。訳文の自然さ、意味の正確さ、ゲーム内用語、ミッションの説明をぜひ確認してください。誤訳や表示の問題は GitHub Issues でスクリーンショットなどを添えて報告できます。翻訳ファイルへの修正提案（pull request）も歓迎します。プログラミングの知識は不要です。 [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [GitHub pull requests](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/pulls) · [CONTRIBUTING.md](../../CONTRIBUTING.md)

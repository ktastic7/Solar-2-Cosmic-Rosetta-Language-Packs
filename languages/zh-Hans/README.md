# Solar 2 简体中文

Solar 2 简体中文补丁为游戏菜单、任务说明、对话和界面文字提供简体中文译文。Rosetta 语言包基于用户提供的社区中文译稿。此包目前仍属实验性预览，已通过数据和字体图集检查，但游戏内排版、不同显卡上的表现和母语审校仍需验证。请先确认适用的 Windows 构建版本，再决定是否安装。

在项目的发行列表中找到简体中文包，下载 ZIP 并阅读 INSTALL.txt。安装前请备份 config.txt、已有的中文语言文件和游戏原始字体。解压后，将 Content 合并到 Solar2.exe 所在目录，再在 AvailableLanguages 中加入 zh。启动游戏后可在设置中选择中文；如设置未生效，可退出游戏后修改配置。此包会替换四个字体文件，切换其他字体补丁前请先恢复原字体。

**实验性预览版，等待游戏内验证 · v003 · `zh`**

- [![下载简体中文补丁 — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.2.0/Solar2-Jianti-Zhongwen-v003.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.2.0/Solar2-Jianti-Zhongwen-v003.zip)
- [所有语言](../../README.md#language-zh-hans)

## 帮助改进简体中文翻译

欢迎中文母语者，特别是同时熟悉英语的朋友，参与审校译文的准确性、自然程度和游戏术语。玩家也可以在游戏中测试语言包、报告显示问题或提出新增语言的建议。无需编程经验；如果愿意，还可以申请将自己的公开用户名列入贡献者名单。

请在译文文件中对照英文原文和现有中文译文。通过拉取请求（Pull Request）直接提交修改时，仅编辑 translation 列，保留键名、英文文本、特殊标记和换行标记。请使用自然的简体中文，不必自行修改字体文件；字体扩展由构建流程处理。不熟悉 GitHub 的话，只需提交一条 issue 说明建议即可。

- [查看和编辑译文文件](TRANSLATIONS.csv)
- [提出翻译修正建议](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md)
- [提交游戏内测试报告](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=language-pack-testing.md)
- [贡献指南（英文）](../../CONTRIBUTING.md)

## 简体中文补丁安装步骤

Solar 2 — Rosetta 简体中文补丁 v003

本指南仅适用于已测试的 Windows 构建版本。此补丁为实验性预览，已通过数据和字体图集检查，游戏内显示、排版、不同 GPU 上的加载表现及母语审校仍待验证。请保留备份。

1. 退出游戏。在 Documents\My Games\Solar2 中找到 config.txt。“文档”文件夹可能已移动或重定向，例如移到 OneDrive，请按实际位置查找。
2. 备份 config.txt。如果 Content\Languages\strung.zh.txt 已存在，也请先备份该文件。
3. 不要叠加安装简体中文、阿拉伯语文字版或孟加拉语这三种字体包。如果已安装其他字体包，请先移除该补丁并从可靠备份恢复原始四个字体。然后在 Solar2.exe 所在目录下，备份 Content\Fonts 中原始的 Venus_10.xnb、Venus_12.xnb、Venus_14.xnb 和 Venus_30.xnb，再安装本包。
4. 解压 ZIP，将 Content 文件夹与 Solar2.exe 旁的 Content 文件夹合并。按提示替换四个 Venus 字体文件，保留 Content\Languages\strung.en.txt。
5. 打开 config.txt，在现有 AvailableLanguages 列表中加入 zh，保留 en 和其他已有代码。如果原来只有英语，可写为 AvailableLanguages=en,zh
6. 启动游戏，在设置中选择中文并应用。如果未生效，退出游戏，将现有 Language 项改为 Language=zh，保存后重新启动游戏。
7. 如果没有中文选项，检查 config.txt 是否位于实际使用的文档目录、列表中是否有 zh，以及 strung.zh.txt 是否位于正在运行的游戏的 Content\Languages 下。若出现方框、错位或加载失败，请检查四个字体是否均已替换且未混用其他字体包，并记录显卡型号与问题画面。
8. 卸载时先退出游戏。恢复备份的四个字体文件，并恢复原有的 strung.zh.txt；若安装前没有该文件，则删除补丁中的 strung.zh.txt。选择英语或将现有的 Language 项改为 Language=en。仅在不再需要中文时从 AvailableLanguages 删除 zh，保留其他代码。也可从备份恢复 config.txt 以找回之前的设置。

本补丁基于用户提供的社区中文译稿。

## 更新内容

v003 更新了双语说明和安装指南。游戏补丁文件保持不变，上一版本仍予以保留。

## 反馈问题

如发现翻译或显示问题，请注明补丁版本、Windows 构建版本、显卡型号和游戏中的具体位置。若方便，请附上截图和对应的原文。

[GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues)

如果安装了多个语言包，请在现有的 AvailableLanguages 设置行中用英文逗号分隔语言代码，例如 AvailableLanguages=en, fr, de, zh（前提是法语、德语也已安装）。保留 en 和其他已安装的语言代码。简体中文与繁体中文（台湾）共用 zh 及 strung.zh.txt，因此一次只能安装一种中文版本。不同的自定义字体包会覆盖相同的四个 Venus 字体文件；请勿混用未经兼容性验证的字体包，切换前先恢复原始字体。

# Solar 2 — 한국어

Solar 2 한국어 패치는 우주 탐험 게임 Solar 2의 메뉴, 임무, 천체와 물체 이름, 인터페이스 등 게임 내 텍스트를 한국어로 즐길 수 있도록 만든 커뮤니티 번역입니다. Cosmic Rosetta의 비공식 미리보기 버전으로, 이미 Solar 2를 보유한 플레이어를 위한 패치입니다. 한글 표시용 글꼴도 포함되어 있으며 일부 화면의 글자 잘림이나 표시 문제는 추가 검토가 필요할 수 있습니다.

**한국어 · v001 · `ko`**

- [![Solar2-Hangugeo-v001.zip — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.3.0/Solar2-Hangugeo-v001.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Hangugeo-v001.zip)
- [INSTALL.txt](INSTALL.txt) · [Installation (English)](INSTALL.en.txt)
- [TRANSLATIONS.csv](TRANSLATIONS.csv)

## INSTALL.txt

Solar 2: Cosmic Rosetta — 한국어 v001

Solar 2: Cosmic Rosetta — 한국어 패치
설치 안내

이 패치는 이미 설치된 Solar 2용 비공식 커뮤니티 번역이며 게임 본체가 아닙니다. Windows용으로 준비되었습니다. 프로젝트 소유자가 일부 조합을 테스트했으나 모든 게임 버전, 플랫폼, 화면 및 언어 조합이 검증되지는 않았습니다.

1. Solar 2를 완전히 종료하세요. Documents/My Games/Solar2에 있는 config.txt를 백업하고(문서 폴더를 다른 곳으로 옮겼다면 해당 파일의 실제 위치를 찾으세요), 기존 Content/Languages/strung.ko.txt가 있다면 함께 백업하세요. Content/Fonts/Venus_10.xnb, Venus_12.xnb, Venus_14.xnb, Venus_30.xnb 네 개의 원본 글꼴 파일도 반드시 백업하세요. 이미 다른 커스텀 글꼴을 설치했다면 먼저 원본을 복원하세요.
2. ZIP 압축을 풀고 Content 폴더를 Solar2.exe 옆의 기존 게임 설치 폴더 내 Content와 병합하세요. 원본 Content/Languages/strung.en.txt는 삭제하지 마세요.
3. 기존 config.txt에서 AvailableLanguages 줄에 반각 쉼표로 구분하여 ko를 추가하세요. 예:
AvailableLanguages=en, ko
프랑스어와 독일어도 설치한 경우:
AvailableLanguages=en, fr, de, ko
설치된 언어의 코드만 입력하고 en 및 기존의 다른 코드를 유지하세요. AvailableLanguages 줄을 새로 중복하여 만들지 마세요.
4. Solar 2를 실행한 다음 설정에서 한국어를 선택하고 적용하세요. 필요한 경우 게임을 종료하고 기존 Language 줄을 Language=ko로 변경하여 저장한 뒤 다시 실행하세요.
5. 메뉴, 대화, 임무 및 인터페이스를 확인하세요. Venus 글꼴은 모든 언어에서 공유됩니다. 서로 다른 커스텀 글꼴을 사용하는 패치를 동시에 설치할 때의 호환성은 보장되지 않습니다. 글꼴을 교체하는 다른 언어 패치로 전환하기 전에는 원본 글꼴을 먼저 복원하세요.

제거 방법
게임을 종료하고 기존 Language 줄을 Language=en으로 변경하세요. 더 이상 한국어가 필요하지 않은 경우에만 AvailableLanguages에서 ko를 제거하고 en과 다른 언어 코드는 그대로 둡니다. 설치된 Content/Languages/strung.ko.txt만 삭제하거나 백업에서 이전 파일을 복원하세요. Venus 글꼴 원본 4개를 복원하세요. 필요한 경우 설정 백업도 복원하고 게임을 다시 실행하세요.

번역 또는 표시 오류를 보고할 때는 패치 및 게임 버전, 플랫폼, 오류가 발생한 위치, 가능하면 화면 캡처를 함께 보내 주세요:
https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs


한국어 원어민과 한국어·영어에 능통한 자원봉사자들의 참여를 환영합니다. 게임 용어, 임무 설명, 번역의 의미와 자연스러움을 검토해 주세요. GitHub Issues에 오류 설명과 화면 캡처를 올리거나, 편집 가능한 번역 파일에 pull request로 수정안을 제안할 수 있습니다. 프로그래밍 경험은 필요하지 않습니다. [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [GitHub pull requests](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/pulls) · [CONTRIBUTING.md](../../CONTRIBUTING.md)

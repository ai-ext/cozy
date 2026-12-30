<p align="center">
  <img src="./media/cozy.webp" alt="갈피, 코지의 대표 캐릭터" width="94">
</p>
<h1 align="center">Cozy</h1>
<p align="center"><a href="./README.md">English</a> · <strong>한국어</strong></p>

<p align="center">
  <strong>Claude Code와 Codex 대화를 코지에서 이어가세요.</strong><br>
  다른 탭에서 일하다가도 알림을 누르면 답변이 도착한 대화로 돌아갑니다.
</p>

<p align="center">
  <a href="https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Browser-1.2.0-Windows-x64.zip"><img src="./media/windows.webp" width="234" alt="Windows x64용 Cozy 1.2.0 ZIP 다운로드"></a>
  <a href="https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Tauri-1.2.0-macOS-arm64.dmg"><strong>macOS Apple Silicon용 Cozy 1.2.0 앱 · DMG 다운로드</strong></a>
</p>

<p align="center">
  <a href="#설치">설치</a> · <a href="#첫-대화">첫 대화</a> · <a href="#주요-기능">주요 기능</a> · <a href="#모찌">모찌</a> · <a href="#mcp">MCP</a> · <a href="#업데이트">업데이트</a> · <a href="#제거">제거</a> · <a href="#문제-해결">문제 해결</a>
</p>

<p align="center"><img src="./media/return-to-chat.gif" width="100%" alt="결제 검증을 요청하고 검색 정리 탭으로 옮깁니다. 알림에서 완료된 결제 검증을 눌러 답변으로 돌아갑니다."></p>

<sub>Cozy 1.0.5의 실제 화면을 녹화했습니다. 프로젝트와 대화, 작업 결과는 시연용입니다.</sub>

## 작업 상태 확인하기

작업 화면의 고양이 모찌가 진행 중인 일과 답이 필요한 대화를 알려 줍니다.

| 지금 상황 | 화면에 보이는 표시 | 누르면 열리는 곳 |
|---|---|---|
| 질문이나 승인이 필요해요 | **답 필요 대화** 말풍선과 대화 수 | 답을 기다리는 대화의 요청 |
| AI가 작업 중이에요 | **작업**과 진행 중인 대화 수 | 진행 중인 대화 |
| 다른 대화에서 답변이 왔어요 | 왼쪽 **알림**의 읽지 않은 결과 | 선택한 답변 |
| 답변을 5분 동안 확인하지 않았어요 | 모찌 옆에 잠깐 뜨는 완료 말풍선 | 해당 대화의 답변 |
| 화면에 다 표시하지 못한 결과가 있어요 | 모찌 옆 **+숫자** | 읽지 않은 알림 목록 |

완료 말풍선을 놓쳤다면 **알림**을 여세요. 모찌를 숨겨도 알림에서 결과를 확인할 수 있습니다.

## 설치

| 운영체제 | 다운로드 | 실행 환경 |
|---|---|---|
| macOS · Apple Silicon | [Cozy 1.2.0 DMG](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Tauri-1.2.0-macOS-arm64.dmg) | 독립 Mac 앱 |
| Windows x64 | [Cozy 1.2.0 ZIP](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Browser-1.2.0-Windows-x64.zip) | 기본 브라우저 |

두 배포본에는 코지를 실행할 런타임이 포함됩니다. 대화에 사용할 AI 도구는 [첫 대화](#첫-대화)에서 연결하세요.

### macOS · Apple Silicon

Apple Silicon Mac과 **macOS 13.5 이상**이 필요합니다. Homebrew는 macOS 13.0~13.4에서도 설치를 막지 않지만, 설치되더라도 13.5보다 낮은 버전에서는 작동을 보장하지 않습니다.

1. `Cozy-Tauri-1.2.0-macOS-arm64.dmg`를 엽니다.
2. **Cozy Tauri.app**을 **Applications**로 옮긴 뒤 그곳에서 실행하세요. 복사가 끝나면 디스크 이미지를 추출하세요.
3. 처음 켤 때 브라우저판 데이터를 가져올지 고릅니다. 가져오기 전에 기존 브라우저판을 종료하세요.

Mac 앱은 별도 데이터 폴더를 씁니다. 대화, 공통 설정, 입력창 초안, 복구 자료, 첨부와 로컬 사용량 기록을 가져올 수 있습니다. 브라우저판 원본은 그대로 남고, 앱의 데이터 폴더에 이미 있는 파일은 건너뜁니다. 계정과 로그인 정보, 명령 허용 기록, 예약과 봇은 가져오지 않습니다. 앱에서 다시 로그인하고 해당 설정을 확인하세요. 편집기에서 저장하지 않은 글도 가져오지 않습니다. 기존 브라우저 폴더 안에 프로젝트의 worktree가 있으면 그 폴더를 보관하세요.

Mac 앱은 창을 닫아도 진행 중인 답을 이어 갑니다. 종료하려면 <kbd>⌘</kbd> + <kbd>Q</kbd>를 누르세요.

앱은 ad hoc 서명을 사용하며 Apple 공증을 받지 않았습니다. DMG 파일의 SHA-256을 [SHA256SUMS](https://github.com/ai-ext/cozy/releases/download/v1.2.0/SHA256SUMS)와 비교하세요. macOS가 실행을 차단하면 보안 보호를 유지하고 [설치와 실행](#설치와-실행)을 확인하세요.

#### Homebrew로 설치

Homebrew도 같은 DMG를 받아 SHA-256을 확인하고 같은 앱을 설치합니다. 터미널에서 다음 명령을 실행하세요. 첫 명령은 처음 한 번만 필요하며 주소까지 입력해야 합니다.

```sh
brew tap ai-ext/cozy https://github.com/ai-ext/cozy.git
brew install --cask ai-ext/cozy/cozy
```

Applications의 **Cozy Tauri.app**을 여세요. Homebrew로 설치해도 앱의 서명은 달라지지 않으므로 처음 켜거나 업그레이드한 뒤 macOS가 실행을 막을 수 있습니다. DMG에서 앱을 이미 옮겨 두었다면 [DMG로 직접 설치한 앱](#dmg로-직접-설치한-앱)을 먼저 확인하세요.

### Windows x64

1. [Windows ZIP](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Browser-1.2.0-Windows-x64.zip)을 받습니다.
2. ZIP을 오른쪽 클릭하고 **모두 압축 풀기**를 고릅니다.
3. 압축을 푼 폴더의 **코지 실행** 바로가기를 엽니다.

기본 브라우저에 코지가 열립니다. 압축을 푼 폴더 전체를 함께 보관하고 실행 창을 열어 두세요. 종료하려면 그 창에서 <kbd>Ctrl</kbd> + <kbd>C</kbd>를 누르세요. 브라우저가 열리지 않으면 [설치와 실행](#설치와-실행)을 확인하세요.

### 이전 Mac 브라우저판

[1.1.0 Mac 브라우저 ZIP](https://github.com/ai-ext/cozy/releases/download/v1.1.0/Cozy-Browser-1.1.0-macOS-arm64.zip)은 계속 받을 수 있습니다. Homebrew는 이제 1.2.0 Mac 앱을 설치합니다. 이미 Homebrew로 설치한 브라우저판은 그대로 남지만 Homebrew에서 더는 새 판을 받지 않습니다. 앱으로 옮기려면 [Homebrew 브라우저판에서 앱으로 전환](#homebrew-브라우저판에서-앱으로-전환)을 확인하세요. 이번 판에는 새 Mac 브라우저 ZIP이 없습니다.

## 1.2.0에서 달라진 점

<p align="center"><img src="./media/cozy-release-flight.webp" width="420" alt="모찌와 동면쥐가 보라색 종이비행기를 타고 함께 날아갑니다."></p>

보드에 적은 요청자, 마감, 원본 링크가 대화로 이어집니다. **현황으로 보기**에서는 여러 폴더의 대화를 모아 보고 카드에서 질문에 답하거나 명령을 이번만 허용할 수 있습니다. 프로젝트와 묶음마다 Claude와 Codex의 기본 계정도 정할 수 있습니다.

열린 대화 안에서 검색하고, 반복할 요청을 예약하고, 승인 카드에서 실행 대상과 사유를 확인하세요. 대화 목록에서 새로 만든 PR과 프로젝트 서버를 열 수 있습니다. 펫 가져오기를 이어서 하거나 저장한 펫의 얼굴과 포즈를 고치고, 요청자 캐릭터와 화해한 뒤 할 일을 시작할 수도 있습니다.

Mac의 메모리 사용과 Windows의 저장·종료 문제도 다듬었습니다. 버전 기록에서는 1.0, 1.1, 1.2마다 다른 그림을 만날 수 있습니다. 전체 내용은 [버전 변경 이력](https://github.com/ai-ext/cozy/releases/tag/v1.2.0)에서 확인하세요. 아래 그림과 녹화에는 원래 촬영 버전 표시를 유지했습니다.

**1.1.0에서 올리시나요?** Mac은 DMG나 Homebrew로 앱을 설치하고 브라우저 데이터를 가져올지 고르세요. Windows는 새 ZIP을 새 폴더에 풀어 실행하세요. 지원되는 설치판은 다음 버전부터 앱 안에서 업데이트할 수 있습니다.

## 첫 대화

화면 언어는 **설정 → 일반 → 언어**에서 바꿀 수 있습니다.

1. **AI 도구를 준비하세요.** [Codex CLI](https://developers.openai.com/codex/cli/)와 [Claude Code](https://code.claude.com/docs/en/quickstart) 중 사용할 도구를 설치하세요. 이미 설치했다면 **설정 → 일반 → 도구 점검**에서 버전을 확인할 수 있습니다.
2. **계정을 연결하세요.** Codex는 **설정 → Codex → ChatGPT 계정으로 로그인**, Claude Code는 **설정 → Claude → Claude 계정으로 로그인**을 선택하세요.
3. **폴더 열기**로 프로젝트를 여세요. 왼쪽에서 이 컴퓨터에 저장된 기존 대화를 이어가거나 **새 대화**를 시작할 수 있습니다.

어디서부터 볼지 막막하다면, 이렇게 물어보세요.

> 이 프로젝트에서 주문 금액과 배송비를 계산하는 코드를 찾아 줘. 무료 배송이 시작되는 금액의 바로 아래, 같은 금액, 바로 위에서 결과가 어떻게 달라지는지 표로 보여 줘.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./media/workspace-dark.webp">
  <img src="./media/workspace-light.webp" width="100%" alt="코지 실제 화면. 왼쪽은 프로젝트별 대화, 가운데는 코드 수정 제안과 배송비 비교표, 오른쪽은 프로젝트 파일입니다.">
</picture>

<sub>작업 화면과 아래 첨부·변경 검토·보드·에이전트 팀 GIF는 Cozy 1.0.0에서 촬영했습니다. luna-shop은 예시 프로젝트입니다.</sub>

## 주요 기능

### 여러 대화를 탭으로 오가기

왼쪽 목록에서 대화를 열면 화면 상단에 탭이 생깁니다. 다른 대화에서 답을 기다리는 동안에도 탭을 전환해 글을 쓰고 파일을 첨부할 수 있습니다.

- **+** 를 누르면 현재 프로젝트에 새 대화가 열립니다. 아직 보내지 않은 새 대화가 있으면 그 초안으로 돌아갑니다.
- **×** 를 누르면 탭만 닫힙니다. 실행 중인 작업은 계속되며 왼쪽 목록에서 다시 열 수 있습니다.
- 각 대화의 글과 첨부는 따로 보관합니다. 같은 브라우저 탭에서 새로고침해도 열어 둔 대화 탭을 복원합니다.

### 파일을 찾아 대화에 첨부하기

입력창에 <kbd>@</kbd>와 이름 일부를 쓰면 프로젝트 안의 파일을 찾을 수 있습니다. 배송비 코드를 수정했다면 테스트 파일을 골라 다음 질문에 첨부해 보세요.

<p align="center"><img src="./media/attach.gif" width="768" alt="입력창에서 @shipping을 입력하고 shipping.test.js를 골라 다음 요청에 첨부하는 화면"></p>

### 제안받은 코드에서 필요한 변경만 고르기

답변의 **변경 검토**를 열면 삭제할 줄과 추가할 줄이 함께 보입니다. 적용할 부분만 선택하세요. 다시 고칠 줄에는 의견을 남기고 **코멘트 보내기**로 원래 대화에 전달할 수도 있습니다.

<img src="./media/review.gif" width="100%" alt="배송비 비교 연산자를 바꾸는 제안을 열고 변경 블록을 골라 적용하는 모습">

<p align="center">
  <a href="https://github.com/ai-ext/cozy/raw/refs/heads/main/media/cozy-tour.mp4"><img src="./media/cozy-preview.gif" width="100%" alt="기능 재연. 주문 금액이 3만 원일 때 배송비가 붙는 문제를 발견하고 변경을 검토한 뒤 무료 배송으로 고칩니다."></a>
</p>
<p align="center">
  <strong>3만 원인데 왜 배송비가 붙었을까요?</strong><br>
  비교 연산자 한 글자를 고치는 과정입니다. (재연)<br><br>
  <a href="https://github.com/ai-ext/cozy/raw/refs/heads/main/media/cozy-tour.mp4"><strong>▶ 소개 영상 받기 · 51초 MP4</strong></a> · <a href="https://github.com/ai-ext/cozy/releases/latest">최신 릴리스</a>
</p>

### 답을 기다리는 대화부터 살펴보기

**보드**에서 진행 중인 일과 답이 필요한 일을 구분하세요. 카드를 누르면 해당 대화로 돌아갑니다. 하나의 답변이 끝나기 전에 할 일이 더 떠오르면 **예약에 추가**로 다음 요청을 쌓아 둘 수 있습니다.

<img src="./media/board.gif" width="100%" alt="보드에서 장바구니 작업 카드를 선택해 대화를 확인한 뒤 다시 보드로 돌아오는 모습">

### 에이전트 팀이 어디까지 왔는지 확인하기

**에이전트 팀**을 열면 작업실에 모인 슬라임이 각 에이전트의 상태를 보여 줍니다. 슬라임을 선택해 맡은 일과 대화를 확인하세요.

Claude가 백그라운드 서브에이전트를 실행하면 입력창 안내 줄에 실행 수가 표시됩니다. 목록을 열어 작업을 확인하거나 하나만 중지하고 나머지는 계속 진행할 수 있습니다. 완료된 결과는 해당 답변의 활동에서 다시 열 수 있습니다. 코지가 다시 시작되면 끝나지 않은 작업은 중단 상태로 표시합니다.

<img src="./media/team.gif" width="100%" alt="작업실에서 움직이는 슬라임을 선택해 에이전트의 역할과 작업 상태를 확인하는 모습">

### 작업을 이어가는 다른 방법

| 이런 상황이라면 | 코지에서 이렇게 해 보세요 |
|---|---|
| 대화가 길어져 새로 시작하고 싶어요 | **인계하고 새 대화**로 지금까지의 작업을 파일에 정리하세요. 그 파일로 다른 AI와 이어갈 수도 있습니다. |
| 작업 중인 코드를 그대로 두고 다른 방법을 시도하고 싶어요 | Git 프로젝트의 **새 대화 위치**에서 별도 작업 폴더(worktree)를 만드세요. |
| 테스트가 실패했어요 | **작업 실행**에서 테스트를 돌리고 출력을 다음 요청에 첨부하세요. |
| GitHub Actions가 실패했어요 | **GitHub → Actions → 이 실패 분석**에서 봇이 짚은 로그를 살펴보세요. **수정 작업 시작**으로 별도 worktree에서 수정을 이어갈 수 있습니다. |

### 대화 명령 사용하기

입력창에서 `/help`를 열면 현재 대화에서 쓸 수 있는 명령을 찾을 수 있습니다.

| 하고 싶은 일 | 명령 |
|---|---|
| 모델·추론 강도·빠른 모드 선택 | `/model` · `/effort` · `/fast` |
| 계정 연결과 권한 확인 | `/status` · `/permissions` |
| MCP 서버 등록과 연결 확인 | `/mcp` |
| 변경 사항 검토, 대화 복제·내보내기 | `/review` · `/fork` · `/export` |
| 최근 서브에이전트 활동으로 이동 | `/agents` |
| Codex 대화에 연결 앱 추가 | `/apps` |

Claude 계정을 여러 개 사용한다면 새 리뷰를 시작하기 전에 입력창의 선택 계정을 확인하세요. 대화를 복제하면 원래 대화에 고정한 Claude 계정도 유지됩니다.

## 모찌

<p align="center"><img src="./media/mochi-walk.gif" width="512" alt="모찌가 걸어가다 뒤돌아 뛰어옵니다."></p>

모찌를 왼쪽 클릭하면 쓰다듬을 수 있고, 드래그하면 다른 곳에 놓을 수 있습니다. **오른쪽 클릭 → 던지기**에서 움직임을 고르세요. 터치 화면에서는 모찌를 짧게 탭하면 메뉴가 열립니다.

| 모드 | 빠르게 끌어 놓으면 | 원하는 곳에 놓으려면 |
|---|---|---|
| **보통** · 기본값 | 짧게 착지한 뒤 놓은 곳에 머물러요. | 원하는 위치에서 바로 놓으세요. |
| **거칠게** | 빠를수록 멀리 날아가요. 벽에서는 되돌아오고 착지할 때 한 번 튀어요. | 잠시 멈췄다가 놓으세요. |

<p align="center"><img src="./media/mochi-throw.gif" width="100%" alt="같은 위치에서 모찌를 끌어 놓습니다. 보통에서는 바로 멈추고, 거칠게에서는 더 멀리 날아갑니다."></p>

<sub>Cozy 1.0.5에서 같은 출발점과 속도로 보통, 거칠게 순서로 비교했습니다. 버튼이나 글을 가리면 모찌가 조금 비켜날 수 있습니다.</sub>

**오른쪽 클릭 → 활발함**에서 얌전·보통·활발을 고르세요. 쉬는 동안 하품·그루밍·우다다·꼬리 쫓기를 합니다. **줘 패기 모드**에서는 여섯 가지 도구, 콤보와 30초 타임어택을 즐길 수 있고, Esc를 누르면 쓰다듬기로 돌아갑니다. 동작 줄이기를 켜면 추가 움직임을 줄입니다.

펫 창의 **펫 고르기 → 새 펫 가져오기**에서 PNG·JPEG·WebP 그림을 올리면 나만의 펫이 됩니다. 얼굴 위치를 찍거나 포즈 시트를 올리고, **AI로 포즈 만들기**를 요청할 수도 있습니다. AI 포즈 제작은 그림을 선택한 대화 도구로 보내며, 결과는 확인 후 적용합니다. 가져온 펫은 이 컴퓨터에 저장합니다. 그림 한 장으로 만든 동작은 근사치여서 어색할 수 있고 소품 위치가 맞지 않을 수 있습니다.

크기는 돌봄 메뉴에서 따로 고릅니다. **설정 → 펫·팀 화면**에서는 이름과 소리, 작업 화면에 표시할지를 바꿀 수 있습니다.

## MCP

**코지에 등록한 여러 계정에서 같은 서버를 쓰려면 사용자 전체(User scope)를 선택하세요.** Claude와 Codex는 설정을 따로 저장합니다. 두 도구에서 모두 쓰려면 각각 등록하세요.

1. 대화 입력창에 `/mcp`를 입력하고 **MCP 서버 관리**를 누르세요. **설정 → MCP**에서도 열 수 있습니다.
2. 도구와 **저장 범위**를 고르세요. 선택 계정으로 저장할 때는 코지에 등록한 계정 중 하나를 지정하세요.
3. 서버 이름과 서버 URL을 입력하거나 서버 하나의 설정 JSON을 입력하고 **MCP 추가**를 누르세요.
4. 사용할 계정을 고른 뒤 **연결 확인·인증**을 누르세요. 인증을 취소하고 다시 시도할 수 있습니다. 대화에서 `/mcp`를 열어 실제 사용할 도구를 확인하세요.

| 저장 범위 | 사용할 곳 | 저장 위치와 공유 범위 |
|---|---|---|
| **사용자 전체** · User scope | 같은 도구의 모든 계정과 프로젝트 | 도구의 사용자 설정에 저장합니다. 같은 설정을 읽는 외부 CLI에서도 사용할 수 있습니다. |
| **선택 계정** | 코지에 따로 등록한 계정 하나 | 코지의 해당 계정에 저장합니다. 대화에 쓰는 계정은 바뀌지 않습니다. |
| **현재 프로젝트** | 지금 연 프로젝트 | 프로젝트 설정 파일을 통해 팀과 공유될 수 있습니다. 비밀값을 넣지 마세요. |
| **현재 프로젝트 · 이 컴퓨터** | 현재 프로젝트에서 선택한 Claude 계정 | 내 컴퓨터의 개인 설정으로 저장합니다. Claude 전용입니다. |

<details>
<summary><strong>서버 설정 JSON은 어디까지 입력하나요?</strong></summary>

서버 이름은 이름 칸에 따로 적으세요. 설정에는 `mcpServers` 안에 있는 서버 한 개의 내용만 입력하세요. 아래 주소는 형식 예시입니다. 실제로 쓸 때는 신뢰하는 서버가 안내하는 주소로 바꾸세요.

```json
{
  "url": "https://example.com/mcp"
}
```

</details>

Slack은 Claude의 공식 Slack 플러그인으로 연결하세요. Codex는 미리 등록한 OAuth 앱이 필요할 수 있으니 코지의 Slack 연결 안내를 따르세요. URL을 넣는 것만으로 Slack 앱 등록이나 로그인이 완료되지는 않습니다.

사용자 설정 폴더를 직접 분리했다면 다른 폴더에는 같은 설정이 자동으로 생기지 않습니다. 서버 등록과 로그인은 별개입니다. 계정마다 인증을 요청하거나 프로젝트 승인이 필요할 수 있습니다. [연결 상태별 해결 방법](#mcp-연결)을 확인하세요.

## Claude Code Mode

**설정 → 실험적 기능**에서 **CLI 기본값 유지**, **끄기**, **켜기 요청** 중 하나를 선택하세요. 다음 요청부터 적용되며 Claude Code의 전역 설정은 바뀌지 않습니다. 읽기 전용·계획·분석 전용 요청에서는 Code Mode를 끕니다.

**켜기 요청**은 코지가 Claude Code에 보내는 설정입니다. Claude가 어떻게 응답했는지는 대화의 상태 표시를 눌러 확인하세요.

| 상태 | 의미 |
|---|---|
| REPL 도구 제공 | Claude가 이 요청에서 사용할 수 있는 도구 목록에 REPL을 포함했습니다. |
| 사용 확인 | Claude가 이 대화에서 REPL을 실제로 호출했습니다. 작업 결과는 답변에서 확인하세요. |
| 일반 도구로 실행 | Claude가 일반 도구로 진행한다고 안내했습니다. |
| 확인 안 됨 | 실제 사용 여부를 판단할 정보가 부족합니다. 대화가 정상적으로 이어져도 표시될 수 있습니다. |

<details>
<summary><strong>버전과 모델 확인 · 기존 대화 이어가기</strong></summary>

코지는 설치된 CLI 버전과 대화에서 선택한 모델, Claude가 응답에 기록한 모델을 구분해 표시합니다. 모델 별칭이나 확인되지 않은 모델은 호환된다고 가정하지 않습니다.

- 현재 [Claude Code Mode 요구사항](https://code.claude.com/docs/en/code-mode#requirements)을 확인하고 Claude Code를 업데이트한 뒤 켜세요. Windows에는 Git for Windows도 필요합니다.
- **설정 → 일반 → 도구 점검**과 대화에서 설치된 CLI와 선택 모델을 확인하세요. 사용 가능 여부는 CLI 버전, 계정, 연결 방식, 조직 정책에 따라 달라질 수 있습니다.
- 기존 Code Mode 대화는 가급적 같은 모델·연결과 켜기 설정으로 이어가세요. [Claude Code 2.1.339 이후](https://github.com/anthropics/claude-code/releases/tag/v2.1.339)에는 모드를 끈 상태로 재개하면 일반 도구로 영구 전환되는 경우가 있습니다.
- 대화가 재개되지 않으면 오류 원문을 확인하세요. Claude가 압축을 권한 경우 `/compact`를 보내거나 이전 모델로 돌아갈 수 있습니다. 코지가 실패한 요청을 자동으로 다시 보내지는 않습니다.

</details>

> 봇과 보드의 개선 중인 부분도 **설정 → 실험적 기능**에서 확인할 수 있습니다.

## 업데이트

- **Mac에서 1.1.0 이하를 쓰는 경우**　[1.2.0 DMG](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Tauri-1.2.0-macOS-arm64.dmg)를 받아 **Cozy Tauri.app**을 Applications로 옮겨 실행하세요. 새 앱에서 브라우저 데이터를 가져올지 묻습니다. 계정은 다시 연결하고 예약, 봇, 명령 허용 설정을 확인하세요. 브라우저판을 Homebrew로 설치했다면 [아래 순서](#homebrew-브라우저판에서-앱으로-전환)를 따르세요.
- **Windows에서 1.1.0 이하를 쓰는 경우**　기존 판을 종료하고 [1.2.0 ZIP](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Browser-1.2.0-Windows-x64.zip)을 새 폴더에 풀어 실행하세요. 같은 Windows 사용자 계정에서는 대화와 설정을 이어서 씁니다.
- **1.2.0에서 다음 판 받기**　**설정 → 업데이트 → 업데이트 확인**에서 새 판을 확인하세요. 지원되는 Mac 앱·Windows ZIP 설치 위치에서는 **지금 업데이트**나 **나중에**를 고를 수 있습니다. 받은 파일을 검증하며 진행 중인 작업이 끝나야 적용할 수 있습니다. 지원되지 않는 설치 위치에서는 이유와 공식 릴리스 링크를 보여 줍니다.

### Homebrew로 설치한 앱

진행 중인 작업을 마치고 <kbd>⌘</kbd> + <kbd>Q</kbd>로 종료한 뒤 다음 명령을 실행하세요.

```sh
brew update
brew upgrade --cask ai-ext/cozy/cozy
```

코지 안에서 업데이트해도 됩니다. Homebrew는 설치된 앱의 버전을 확인하므로 같은 버전을 다시 설치하지 않습니다.

### Homebrew 브라우저판에서 앱으로 전환

`brew upgrade`만으로는 1.1.0 브라우저판이 앱으로 바뀌지 않습니다. 앱을 따로 설치한 뒤 이전 판을 제거하세요.

1. 진행 중인 작업을 마치고 브라우저판을 실행한 터미널에서 <kbd>Ctrl</kbd> + <kbd>C</kbd>로 종료합니다.
2. 앱을 설치합니다.

   ```sh
   brew update
   brew install --cask ai-ext/cozy/cozy
   ```

3. **Cozy Tauri.app**을 열어 브라우저 데이터를 가져올지 고르고 대화와 설정을 확인합니다. 계정, 예약, 봇, 명령 허용 설정은 다시 해야 합니다.
4. 프로젝트에서 `git worktree list`를 실행합니다. `Cellar/cozy`가 들어간 경로가 나오면 제거할 때 그 폴더도 지워지므로 브라우저판을 남겨 두세요. 없고 브라우저판이 더 필요하지 않으면 그 판만 제거합니다.

   ```sh
   brew uninstall --formula cozy
   ```

4번에서 `brew uninstall ai-ext/cozy/cozy`를 쓰지 마세요. 이제 이 이름은 새 앱을 가리키므로 새 앱이 제거됩니다.

### DMG로 직접 설치한 앱

Applications에 **Cozy Tauri.app**이 이미 있으면 `brew install --cask`는 앱을 그대로 두고 멈춥니다. Homebrew 없이 코지 안에서 계속 업데이트해도 됩니다. Homebrew로 관리하려면 **설정 → 업데이트**에서 새 판이 없는지 확인한 뒤 다음 명령을 실행하세요.

```sh
brew tap ai-ext/cozy https://github.com/ai-ext/cozy.git
brew install --cask --adopt ai-ext/cozy/cozy
```

마지막 명령은 지금 있는 앱을 등록할 뿐 바꾸지 않습니다. 앱이 이전 버전이면 코지 안에서 먼저 업데이트하세요. 그러지 않으면 Homebrew가 최신 버전으로 기록해 업그레이드를 건너뜁니다.

## 제거

진행 중인 작업을 마친 뒤 Mac 앱은 <kbd>⌘</kbd> + <kbd>Q</kbd>로 종료하세요. Windows판은 실행 창에서 <kbd>Ctrl</kbd> + <kbd>C</kbd>로 종료합니다.

- **Mac 앱**은 Applications의 **Cozy Tauri.app**을 제거하세요. Homebrew로 설치했다면 대신 `brew uninstall --cask ai-ext/cozy/cozy`를 실행하세요.
- **Windows ZIP**은 압축을 풀었던 코지 실행 폴더만 삭제하고 프로젝트 폴더는 보관하세요.
- **이전 Homebrew 브라우저판**이 더 필요하지 않으면 종료한 뒤 `brew uninstall --formula cozy`로 제거할 수 있습니다. 해당 폴더 안에 프로젝트의 worktree가 있으면 보관하세요.

대화와 설정, 초안은 각 판의 별도 데이터 폴더에 남습니다. 제거 전에 **설정 → 정보 → 데이터 폴더 → 폴더 열기**에서 위치를 확인하고 필요한 내용을 백업하세요. 코지를 제거해도 Claude와 Codex 사용자 설정에 추가한 MCP 서버는 남습니다.

## 문제 해결

### MCP 연결

서버가 목록에 보여도 대화의 권한에 따라 사용할 수 있는 도구가 달라집니다. Claude의 계획 모드와 분석 전용 요청은 설정에 등록한 MCP를 불러오지 않습니다. 읽기 전용 대화에서는 해당 프로젝트의 설정을 신뢰하는지 확인하세요. 신뢰하는 프로젝트에서만 허용하세요.

| 상태 | 다음 단계 |
|---|---|
| 연결됨 | 인증을 반복할 필요가 없습니다. |
| 인증 필요 | **인증**을 눌러 브라우저에서 완료하세요. Windows의 Claude 인증 창은 완료될 때까지 열어 두세요. |
| 실행 파일 없음 | 서버 설정에 적힌 실행 파일의 설치 위치를 확인하세요. |
| 프로젝트에서 꺼짐 · 승인 필요 | Claude Code에서 해당 프로젝트의 서버 사용 여부를 확인하세요. |

브라우저 인증이 끝나면 코지가 연결을 다시 확인합니다. 자동으로 돌아오지 않고 Claude Code가 콜백 주소를 요청할 때만 해당 서버의 입력칸을 사용하세요. 콜백 주소에는 인증 정보가 포함될 수 있으므로 대화나 공개 이슈에 붙여 넣지 마세요.

### 설치와 실행

<details>
<summary><strong>Mac에서 처음 열 때 경고가 나오나요?</strong></summary>

Cozy Tauri.app은 ad hoc 서명을 사용하며 Apple 공증을 받지 않았습니다. [공식 릴리스](https://github.com/ai-ext/cozy/releases/tag/v1.2.0)에서 DMG를 받고 SHA-256을 [SHA256SUMS](https://github.com/ai-ext/cozy/releases/download/v1.2.0/SHA256SUMS)와 비교하세요.

```sh
shasum -a 256 Cozy-Tauri-1.2.0-macOS-arm64.dmg
```

값이 다르거나 macOS가 파일 손상 또는 악성 소프트웨어를 알리면 실행을 중단하세요. 실행이 차단되면 보안 보호를 유지하고 [정확한 오류 메시지를 알려 주세요](https://github.com/ai-ext/cozy/issues). [Apple의 앱 보안 안내](https://support.apple.com/ko-kr/102445)에서 경고의 의미를 확인할 수 있습니다.

</details>

<details>
<summary><strong>Windows에서 브라우저가 열리지 않나요?</strong></summary>

Windows 실행 창에 표시된 `http://127.0.0.1`로 시작하는 주소를 포트 번호까지 복사해 브라우저에서 여세요. 실행 창도 뜨지 않으면 압축을 푼 폴더에서 PowerShell을 열고 다음 명령을 실행하세요.

```powershell
.\node.exe .
```

Mac에서는 Applications의 **Cozy Tauri.app**을 실행하세요. 자체 창으로 열리며 브라우저 탭이나 터미널 명령이 필요하지 않습니다.

</details>

## 문의

[Issues](https://github.com/ai-ext/cozy/issues)에 남겨 주세요. 오류를 알릴 때는 **설정 → 정보 → 버전 정보 복사**로 가져온 버전과 운영체제, 재현 순서를 적어 주세요. 공개 글에 화면이나 로그를 첨부하기 전에 개인 정보와 비밀값을 가려 주세요.

<p align="center"><img src="./media/cozy-release-letter.webp" width="180" alt="종이비행기를 건넵니다."> <img src="./media/cozy-release-flight.webp" width="180" alt="모찌와 동면쥐가 함께 날아갑니다."></p>

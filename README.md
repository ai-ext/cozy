<p align="center">
  <img src="./media/cozy.webp" alt="" width="94">
</p>
<h1 align="center">Cozy</h1>
<p align="center">
  <strong>터미널에서 시작한 대화를 브라우저에서 이어가세요.</strong><br>
  Codex와 Claude Code의 작업을 한곳에서 보고, 제안받은 코드를 한 줄씩 검토하세요.
</p>

<p align="center">
  <a href="https://github.com/ai-ext/cozy/releases/download/v1.0.0/Cozy-Browser-1.0.0-Windows-x64.zip"><img src="./media/windows.png" width="234" alt="Windows x64용 Cozy 1.0.0 ZIP 다운로드"></a>
  <a href="https://github.com/ai-ext/cozy/releases/download/v1.0.0/Cozy-Browser-1.0.0-macOS-arm64.zip"><img src="./media/macos.png" width="234" alt="macOS Apple Silicon용 Cozy 1.0.0 ZIP 다운로드"></a>
</p>

<p align="center">
  <a href="#설치">설치</a>　·　<a href="#첫-대화">첫 대화</a>　·　<a href="#주요-기능">주요 기능</a>　·　<a href="#업데이트와-문의">업데이트와 문의</a>
</p>

<p align="center">
  <a href="https://github.com/ai-ext/cozy/raw/refs/heads/main/media/cozy-tour.mp4"><img src="./media/cozy-preview.gif" width="100%" alt="기능 재연. 주문 금액이 3만 원일 때 배송비가 붙는 문제를 발견하고 변경을 검토한 뒤 무료 배송으로 고칩니다."></a>
</p>
<p align="center">
  <strong>30,000원부터 무료인데, 왜 배송비가 붙었을까요?</strong><br>
  위 장면은 비교 연산자 한 글자를 고치는 과정을 재연한 예시입니다.<br><br>
  <a href="https://github.com/ai-ext/cozy/raw/refs/heads/main/media/cozy-tour.mp4"><strong>▶ 기능 소개 영상 받기 · 51초 · MP4</strong></a>　·　<a href="https://github.com/ai-ext/cozy/releases/latest">최신 릴리스</a>
</p>

## 설치

위 버튼에서 **Cozy 1.0.0**을 받으세요. ZIP에 Node.js가 들어 있어 따로 설치할 필요가 없습니다.

| 순서 | Windows x64 | macOS · Apple Silicon |
|---|---|---|
| 1. 다운로드 | [Windows ZIP](https://github.com/ai-ext/cozy/releases/download/v1.0.0/Cozy-Browser-1.0.0-Windows-x64.zip) | [Mac ZIP](https://github.com/ai-ext/cozy/releases/download/v1.0.0/Cozy-Browser-1.0.0-macOS-arm64.zip) |
| 2. 압축 풀기 | ZIP을 오른쪽 클릭하고 **모두 압축 풀기** | Finder에서 ZIP을 두 번 클릭 |
| 3. 실행 | 폴더 안의 **코지 실행** 바로가기를 두 번 클릭 | 폴더 안의 **코지 실행.command**를 두 번 클릭 |

기본 브라우저에 코지가 열립니다. **사용하는 동안 실행 창은 열어 두세요.** 종료하려면 실행 창에서 <kbd>Ctrl</kbd> + <kbd>C</kbd>를 누르세요.

<details>
<summary><strong>브라우저가 열리지 않나요?</strong></summary>

실행 창에 표시된 `http://127.0.0.1`로 시작하는 주소를 포트 번호까지 복사해 브라우저에서 여세요.

실행 창도 뜨지 않으면 압축을 푼 폴더에서 직접 실행해 보세요.

**Windows · PowerShell**

```powershell
.\node.exe .
```

**macOS · 터미널**

```sh
./node .
```

</details>

## 첫 대화

1. **AI 도구를 준비하세요.** [Codex CLI](https://developers.openai.com/codex/cli/)와 [Claude Code](https://code.claude.com/docs/en/quickstart) 중 사용할 도구를 설치하세요. 이미 설치했다면 **설정 → 일반 → 도구 점검**에서 버전을 확인할 수 있습니다.
2. **계정을 연결하세요.** Codex는 **설정 → Codex → ChatGPT 계정으로 로그인**, Claude Code는 **설정 → Claude → Claude 계정으로 로그인**을 선택하세요.
3. **폴더 열기**로 프로젝트를 여세요. 왼쪽에서 이 컴퓨터에 저장된 기존 대화를 이어가거나 **새 대화**를 시작할 수 있습니다.

어디서부터 볼지 막막하다면, 이렇게 물어보세요.

> 이 프로젝트에서 주문 금액과 배송비를 계산하는 코드를 찾아 줘. 무료 배송이 시작되는 금액의 바로 아래, 같은 금액, 바로 위에서 결과가 어떻게 달라지는지 표로 보여 줘.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./media/workspace-dark.png">
  <img src="./media/workspace-light.png" width="100%" alt="코지 실제 화면. 왼쪽은 프로젝트별 대화, 가운데는 코드 수정 제안과 배송비 비교표, 오른쪽은 프로젝트 파일입니다.">
</picture>

<sub>이 화면과 아래 기능별 GIF는 Cozy 1.0.0에서 촬영했습니다. luna-shop은 가상 프로젝트이며 대화·계정 사용량·작업 상태는 시연용 데이터입니다.</sub>

## 주요 기능

### 파일을 찾아 대화에 첨부하기

입력창에 <kbd>@</kbd>와 이름 일부를 쓰면 프로젝트 안의 파일을 찾을 수 있습니다. 배송비 코드를 수정했다면 테스트 파일을 골라 다음 질문에 첨부해 보세요.

<p align="center"><img src="./media/attach.gif" width="768" alt="입력창에서 @shipping을 입력하고 shipping.test.js를 골라 다음 요청에 첨부하는 화면"></p>

### 제안받은 코드에서 필요한 변경만 고르기

답변의 **변경 검토**를 열면 삭제할 줄과 추가할 줄이 함께 보입니다. 적용할 부분만 선택하세요. 다시 고칠 줄에는 의견을 남기고 **코멘트 보내기**로 원래 대화에 전달할 수도 있습니다.

<img src="./media/review.gif" width="100%" alt="배송비 비교 연산자를 바꾸는 제안을 열고 변경 블록을 골라 적용하는 모습">

### 답을 기다리는 대화부터 살펴보기

**보드**에서 진행 중인 일과 답이 필요한 일을 구분하세요. 카드를 누르면 해당 대화로 돌아갑니다. 하나의 답변이 끝나기 전에 할 일이 더 떠오르면 **예약에 추가**로 다음 요청을 쌓아 둘 수 있습니다.

<img src="./media/board.gif" width="100%" alt="보드에서 장바구니 작업 카드를 선택해 대화를 확인한 뒤 다시 보드로 돌아오는 모습">

### 에이전트 팀이 어디까지 왔는지 확인하기

**에이전트 팀**을 열면 작업실에 모인 슬라임이 각 에이전트의 상태를 보여 줍니다. 슬라임을 선택해 맡은 일과 대화를 확인하세요.

<img src="./media/team.gif" width="100%" alt="작업실에서 움직이는 슬라임을 선택해 에이전트의 역할과 작업 상태를 확인하는 모습">

### 작업을 이어가는 다른 방법

| 이런 상황이라면 | 코지에서 이렇게 해 보세요 |
|---|---|
| 대화가 길어져 새로 시작하고 싶어요 | **인계하고 새 대화**로 지금까지의 작업을 파일에 정리하세요. 그 파일로 다른 AI와 이어갈 수도 있습니다. |
| 작업 중인 코드를 그대로 두고 다른 방법을 시도하고 싶어요 | Git 프로젝트의 **새 대화 위치**에서 별도 작업 폴더(worktree)를 만드세요. |
| 테스트가 실패했어요 | **작업 실행**에서 테스트를 돌리고 출력을 다음 요청에 첨부하세요. |
| GitHub Actions가 실패했어요 | **GitHub → Actions → 이 실패 분석**에서 봇이 짚은 로그를 살펴보세요. **수정 작업 시작**으로 별도 worktree에서 수정을 이어갈 수 있습니다. |

> **봇과 보드는 실험적 기능입니다.** 설정 → 실험적 기능에서 개선 중인 부분을 확인할 수 있습니다.

<details>
<summary><strong>작업 화면을 돌아다니는 고양이는 누구인가요?</strong></summary>

모찌입니다. 옆에 표시되는 숫자는 진행 중인 대화 수입니다. 질문이나 승인을 기다리는 대화가 생기면 말풍선이 뜹니다. 모찌를 눌러 해당 요청을 열거나, 잠깐 쉬는 동안 공을 던져 주세요.

</details>

## 업데이트와 문의

- **업데이트 확인**　**설정 → 업데이트 → 업데이트 확인**에서 이 저장소의 정식 릴리스를 확인하세요. **새 버전 열기**로 ZIP을 받거나 [최신 릴리스](https://github.com/ai-ext/cozy/releases/latest)의 **Assets**에서 파일을 고를 수 있습니다.
- **새 버전 설치**　기존 실행 창에서 <kbd>Ctrl</kbd> + <kbd>C</kbd>로 코지를 종료하고 새 ZIP을 **새 폴더**에 풀어 실행하세요. 같은 컴퓨터의 같은 사용자 계정에서는 대화와 설정을 이어서 씁니다.
- **버그 신고와 기능 제안**　[Issues](https://github.com/ai-ext/cozy/issues)에 남겨 주세요. 오류를 알릴 때는 **설정 → 정보 → 버전 정보 복사**로 가져온 버전과 운영체제, 재현 순서를 적어 주세요. 공개 글에 화면이나 로그를 첨부하기 전에 개인 정보와 비밀값을 가려 주세요.

<p align="center"><img src="./media/cozy-release.webp" width="118" alt=""></p>

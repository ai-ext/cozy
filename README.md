<p align="center">
  <img src="./media/cozy.webp" alt="" width="94">
</p>
<h1 align="center">Cozy</h1>
<p align="center">
  <strong>터미널 대화를 브라우저에서 이어가세요.</strong><br>
  Codex와 Claude Code를 한 화면에서 쓰고<br>제안받은 코드를 한 줄씩 검토하세요.
</p>

<p align="center">
  <a href="https://github.com/ai-ext/cozy/releases/download/v1.0.5/Cozy-Browser-1.0.5-Windows-x64.zip"><img src="./media/windows.webp" width="234" alt="Windows x64용 Cozy 1.0.5 ZIP 다운로드"></a>
  <a href="https://github.com/ai-ext/cozy/releases/download/v1.0.5/Cozy-Browser-1.0.5-macOS-arm64.zip"><img src="./media/macos.webp" width="234" alt="macOS Apple Silicon용 Cozy 1.0.5 ZIP 다운로드"></a>
</p>

<p align="center">
  <a href="#설치">설치</a> · <a href="#첫-대화">첫 대화</a> · <a href="#주요-기능">주요 기능</a> · <a href="#업데이트와-문의">업데이트와 문의</a>
</p>

<p align="center">
  <a href="https://github.com/ai-ext/cozy/raw/refs/heads/main/media/cozy-tour.mp4"><img src="./media/cozy-preview.gif" width="100%" alt="기능 재연. 주문 금액이 3만 원일 때 배송비가 붙는 문제를 발견하고 변경을 검토한 뒤 무료 배송으로 고칩니다."></a>
</p>
<p align="center">
  <strong>3만 원인데 왜 배송비가 붙었을까요?</strong><br>
  비교 연산자 한 글자를 고치는 과정입니다. (재연)<br><br>
  <a href="https://github.com/ai-ext/cozy/raw/refs/heads/main/media/cozy-tour.mp4"><strong>▶ 소개 영상 받기 · 51초 MP4</strong></a> · <a href="https://github.com/ai-ext/cozy/releases/latest">최신 릴리스</a>
</p>

## 설치

**Apple Silicon Mac**은 Homebrew 또는 ZIP으로, **Windows x64**는 ZIP으로 설치하세요. 두 방식 모두 Node.js와 인계 도우미·CI 로그 분석에 필요한 실행 파일을 포함합니다. ZIP은 폴더 전체를 풀어 사용하세요.

### macOS · Homebrew

터미널에서 아래 명령을 순서대로 실행하세요. 첫 두 줄은 처음 설치할 때만 필요합니다.

```sh
brew tap ai-ext/cozy https://github.com/ai-ext/cozy.git
brew install ai-ext/cozy/cozy
cozy
```

이 저장소에서 관리하는 [설치 파일](./Formula/cozy.rb)이 Mac용 ZIP의 SHA-256을 확인합니다. 다음부터는 터미널에서 `cozy`를 실행하세요.

### Windows · macOS ZIP

| 순서 | Windows x64 | macOS · Apple Silicon |
|---|---|---|
| 1. 다운로드 | [Windows ZIP](https://github.com/ai-ext/cozy/releases/download/v1.0.5/Cozy-Browser-1.0.5-Windows-x64.zip) | [Mac ZIP](https://github.com/ai-ext/cozy/releases/download/v1.0.5/Cozy-Browser-1.0.5-macOS-arm64.zip) |
| 2. 압축 풀기 | ZIP을 오른쪽 클릭하고 **모두 압축 풀기** | Finder에서 ZIP을 두 번 클릭 |
| 3. 실행 | 폴더 안의 **코지 실행** 바로가기를 두 번 클릭 | 폴더 안의 **코지 실행.command**를 두 번 클릭 |

기본 브라우저에 코지가 열립니다. **사용하는 동안 실행 창은 열어 두세요.** 종료하려면 실행 창에서 <kbd>Ctrl</kbd> + <kbd>C</kbd>를 누르세요.

<details>
<summary><strong>Mac에서 처음 열 때 경고가 나오나요?</strong></summary>

코지 ZIP은 Apple 공증을 받지 않았습니다. **파일이 손상되었거나 Mac을 손상시킨다는 경고라면 실행을 중단하세요.**

개발자 또는 악성 소프트웨어 여부를 확인할 수 없다는 경고라면 다음 순서로 확인하세요.

1. [공식 릴리스](https://github.com/ai-ext/cozy/releases/tag/v1.0.5)에서 받은 ZIP인지 확인하세요.
2. ZIP이 있는 폴더에서 아래 명령을 실행하고, 결과를 [SHA256SUMS](https://github.com/ai-ext/cozy/releases/download/v1.0.5/SHA256SUMS)의 Mac 파일 값과 비교하세요. 값이 다르면 실행하지 마세요.

   ```sh
   shasum -a 256 Cozy-Browser-1.0.5-macOS-arm64.zip
   ```

3. 출처를 신뢰하고 값이 일치하면 **시스템 설정 → 개인정보 보호 및 보안**에서 해당 파일의 **그래도 열기** 버튼이 표시되는 경우에만 선택하세요. 버튼이 없다면 보안 설정을 변경하지 말고 위 Homebrew 설치 방법을 확인하세요.

[Apple의 Mac 앱 실행 안내](https://support.apple.com/ko-kr/102445)

</details>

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
  <source media="(prefers-color-scheme: dark)" srcset="./media/workspace-dark.webp">
  <img src="./media/workspace-light.webp" width="100%" alt="코지 실제 화면. 왼쪽은 프로젝트별 대화, 가운데는 코드 수정 제안과 배송비 비교표, 오른쪽은 프로젝트 파일입니다.">
</picture>

<sub>이 화면과 아래 기능별 GIF는 Cozy 1.0.0에서 촬영했습니다. luna-shop은 가상 프로젝트이며 대화·계정 사용량·작업 상태는 시연용 데이터입니다.</sub>

## 주요 기능

### 여러 대화를 탭으로 오가기

왼쪽 목록에서 대화를 열면 화면 상단에 탭이 생깁니다. 다른 대화에서 답을 기다리는 동안에도 탭을 전환해 글을 쓰고 파일을 첨부할 수 있습니다.

- **+** 를 누르면 현재 프로젝트에 새 대화가 열립니다. 아직 보내지 않은 새 대화가 있으면 그 초안으로 돌아갑니다.
- **×** 를 누르면 탭만 닫힙니다. 실행 중인 작업은 계속되며 왼쪽 목록에서 다시 열 수 있습니다.
- 각 대화의 글과 첨부는 따로 보관합니다. 같은 브라우저 탭에서 새로고침해도 열어 둔 대화 탭을 복원합니다.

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

### MCP 서버 추가와 연결 확인

대화 입력창에 `/mcp`를 입력하고 **MCP 서버 관리**를 누르세요. **설정 → MCP**에서도 같은 화면을 열 수 있습니다.

1. Claude 또는 Codex를 고르고 **저장 범위**를 선택하세요.
2. 서버 이름과 서버 하나의 설정 JSON을 입력한 뒤 **MCP 추가**를 누르세요.
3. 새 대화에서 `/mcp`를 열어 연결 상태를 확인하세요.

| 저장 범위 | 어디에 적용되나요? |
|---|---|
| 사용자 전체 | 선택한 도구의 모든 계정과 프로젝트에서 사용합니다. |
| 선택 계정 | 코지에 별도로 추가한 계정 하나에 적용합니다. 현재 대화의 계정은 바뀌지 않습니다. |
| 현재 프로젝트 | 프로젝트 설정에 저장합니다. 팀에 공유될 수 있으니 비밀값을 넣지 마세요. |
| 현재 프로젝트 · 이 컴퓨터 | Claude에서 선택한 계정으로 이 프로젝트에서만 사용합니다. |

신뢰하는 서버만 등록하세요. 프로젝트 설정은 별도 승인이나 신뢰 설정이 필요할 수 있습니다.

| 상태 | 다음 단계 |
|---|---|
| 연결됨 | 인증을 반복할 필요가 없습니다. |
| 인증 필요 | **인증**을 눌러 브라우저에서 완료하세요. Windows의 Claude 인증 창은 완료될 때까지 열어 두세요. |
| 실행 파일 없음 | 서버 설정에 적힌 실행 파일의 설치 위치를 확인하세요. |
| 프로젝트에서 꺼짐 · 승인 필요 | Claude Code에서 해당 프로젝트의 서버 사용 여부를 확인하세요. |

브라우저 인증이 끝나면 코지가 연결을 다시 확인합니다. 자동으로 돌아오지 않고 Claude Code가 콜백 주소를 요청할 때만 해당 서버의 입력칸을 사용하세요. 콜백 주소에는 인증 정보가 포함될 수 있으므로 대화나 공개 이슈에 붙여 넣지 마세요.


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

### Claude Code Mode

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

- [Claude Code의 기본 요구사항](https://code.claude.com/docs/en/code-mode#requirements)은 네이티브 빌드 2.1.323 이상입니다. Windows에는 Git for Windows가 필요합니다. 코지는 비대화형으로 Claude Code를 실행하므로 최신 버전을 권장합니다.
- 공식 문서에 명시된 모델은 Opus 5.5, Sonnet 5.5, Haiku 5.5, Fable 5.2입니다. CLI 버전, 계정, 연결 방식, 조직 정책에 따라 달라질 수 있습니다.
- 기존 Code Mode 대화는 가급적 같은 모델·연결과 켜기 설정으로 이어가세요. [Claude Code 2.1.339 이후](https://github.com/anthropics/claude-code/releases/tag/v2.1.339)에는 모드를 끈 상태로 재개하면 일반 도구로 영구 전환되는 경우가 있습니다.
- 대화가 재개되지 않으면 오류 원문을 확인하세요. Claude가 압축을 권한 경우 `/compact`를 보내거나 이전 모델로 돌아갈 수 있습니다. 코지가 실패한 요청을 자동으로 다시 보내지는 않습니다.

</details>

> 봇과 보드의 개선 중인 부분도 **설정 → 실험적 기능**에서 확인할 수 있습니다.

<details>
<summary><strong>작업 화면을 돌아다니는 고양이는 누구인가요?</strong></summary>

모찌입니다. 옆에 표시되는 숫자는 진행 중인 대화 수입니다. 질문이나 승인을 기다리는 대화가 생기면 말풍선이 뜹니다. 말풍선을 누르면 해당 요청을 열 수 있습니다. 모찌를 **오른쪽 클릭**하면 돌봄 메뉴가 열립니다. 왼쪽 클릭으로 반응을 보거나 드래그해서 옮겨 보세요. 터치 화면에서는 모찌를 짧게 탭하세요.

돌봄 메뉴의 **던지기**에서 모드를 바꿀 수 있습니다.

- **보통**은 빠르게 끌어도 놓은 자리에 멈춥니다.
- **거칠게**는 손을 놓는 속도에 따라 멀리 날아갑니다. 벽에 부딪히면 되돌아오고 착지할 때 한 번 튑니다. 잠깐 멈췄다 놓으면 가볍게 내려앉습니다.

</details>

## 업데이트와 문의

- **업데이트 확인**　**설정 → 업데이트 → 업데이트 확인**에서 이 저장소의 정식 릴리스를 확인하세요. **새 버전 열기**로 ZIP을 받거나 [최신 릴리스](https://github.com/ai-ext/cozy/releases/latest)의 **Assets**에서 파일을 고를 수 있습니다.
- **Homebrew 업데이트**　코지를 종료하고 `brew update`와 `brew upgrade ai-ext/cozy/cozy`를 차례로 실행한 뒤 `cozy`로 다시 여세요.
- **ZIP 업데이트**　기존 실행 창에서 <kbd>Ctrl</kbd> + <kbd>C</kbd>로 코지를 종료하고 새 ZIP을 **새 폴더**에 풀어 실행하세요. 같은 컴퓨터의 같은 사용자 계정에서는 대화와 설정을 이어서 씁니다.
- **버그 신고와 기능 제안**　[Issues](https://github.com/ai-ext/cozy/issues)에 남겨 주세요. 오류를 알릴 때는 **설정 → 정보 → 버전 정보 복사**로 가져온 버전과 운영체제, 재현 순서를 적어 주세요. 공개 글에 화면이나 로그를 첨부하기 전에 개인 정보와 비밀값을 가려 주세요.

<p align="center"><img src="./media/cozy-release.webp" width="118" alt=""></p>

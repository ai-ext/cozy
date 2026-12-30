<p align="center">
  <img src="./media/cozy.webp" alt="Galpi, the Cozy app character" width="94">
</p>
<h1 align="center">Cozy</h1>
<p align="center"><strong>English</strong> · <a href="./README.ko.md">한국어</a></p>

<p align="center">
  <strong>Use Claude Code and Codex side by side in Cozy.</strong><br>
  Work in another tab while a task runs. When the answer arrives, click the notification to jump straight to it.
</p>

<p align="center">
  <a href="https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Browser-1.2.0-Windows-x64.zip"><img src="./media/windows.en.png" width="234" alt="Download Cozy 1.2.0 for Windows x64 (ZIP)"></a>
  <a href="https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Tauri-1.2.0-macOS-arm64.dmg"><strong>Download Cozy 1.2.0 for macOS · Apple Silicon · DMG</strong></a>
</p>

<p align="center">
  <a href="#install">Install</a> · <a href="#first-chat">First chat</a> · <a href="#features">Features</a> · <a href="#mochi">Mochi</a> · <a href="#mcp">MCP</a> · <a href="#update">Update</a> · <a href="#uninstall">Uninstall</a> · <a href="#troubleshooting">Troubleshooting</a>
</p>

<p align="center"><img src="./media/return-to-chat.en.gif" width="100%" alt="Ask Claude to check the free-shipping threshold, switch to Search improvements, then open the completed Checkout checks reply from Notifications."></p>

<sub>Recorded in Cozy 1.0.5 with a sample project and simulated replies.</sub>

## Follow a task across chats

Mochi, the cat in your workspace, keeps track of running tasks and chats that need your attention.

| When | Look for | Click to open |
|---|---|---|
| An agent asks a question or requests approval | A **Needs reply** bubble with a chat count | The request waiting for you |
| An agent is working | **Working** and the number of active chats | A running chat |
| A reply arrives in another chat | An unread result in **Notifications** on the left | The reply you select |
| A reply has gone unread for five minutes | A brief bubble with the chat title | The reply in that chat |
| There are more results than fit on screen | A **+** count beside Mochi | The unread notifications list |

Missed a bubble? Open **Notifications**. Your results are still there even when Mochi is hidden.

<a name="설치"></a>

## Install

| Platform | Download | Runs in |
|---|---|---|
| macOS on Apple Silicon | [Cozy 1.2.0 DMG](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Tauri-1.2.0-macOS-arm64.dmg) | A standalone Mac app |
| Windows x64 | [Cozy 1.2.0 ZIP](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Browser-1.2.0-Windows-x64.zip) | Your default browser |

Both downloads include the runtime Cozy needs. Connect your AI tool as described in [First chat](#first-chat).

### macOS on Apple Silicon

Requires an Apple Silicon Mac with **macOS 13.5 or later**. Homebrew does not block installation on macOS 13.0–13.4, but a successful install does not guarantee that the app works on versions earlier than 13.5.

1. Open `Cozy-Tauri-1.2.0-macOS-arm64.dmg`.
2. Drag **Cozy Tauri.app** to **Applications**, then open it there. Eject the disk image after copying the app.
3. On first launch, choose whether to import data from the browser edition. Quit the old edition before importing.

The Mac app has its own data folder. The import can copy chats, common settings, composer drafts, recovery data, attachments and local usage records. It keeps the browser edition's original data and skips files already present in the app's profile. Accounts, sign-in credentials, approval rules, schedules and bots are not imported. Sign in again and review those settings in the app. Unsaved editor text is not imported. Keep the old browser folder if your projects use worktrees created inside it.

Closing the Mac window leaves ongoing replies running. Use <kbd>⌘</kbd> + <kbd>Q</kbd> to quit.

The app is ad hoc signed and has not been notarized by Apple. Check the DMG against [SHA256SUMS](https://github.com/ai-ext/cozy/releases/download/v1.2.0/SHA256SUMS). If macOS blocks the app, leave its security protections in place and see [Installation and startup](#installation-and-startup).

#### Install with Homebrew

Homebrew installs the same app from the same DMG and checks its SHA-256. Run these commands in Terminal. The first one is needed only once and must include the address.

```sh
brew tap ai-ext/cozy https://github.com/ai-ext/cozy.git
brew install --cask ai-ext/cozy/cozy
```

Open **Cozy Tauri.app** from Applications. Homebrew does not change the app's signature, so macOS may still block it on first launch or after an upgrade. If you already copied the app from the DMG, see [Mac app installed from the DMG](#mac-app-installed-from-the-dmg) first.

### Windows x64

1. Download the [Windows ZIP](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Browser-1.2.0-Windows-x64.zip).
2. Right-click the ZIP and choose **Extract All**.
3. Open the **코지 실행** shortcut in the extracted folder. Its name means “Run Cozy.”

Cozy opens in your default browser. Keep the whole extracted folder together and leave the terminal window open. Press <kbd>Ctrl</kbd> + <kbd>C</kbd> there to quit. If the browser does not open, see [Installation and startup](#installation-and-startup).

### Previous Mac browser edition

The [1.1.0 Mac browser ZIP](https://github.com/ai-ext/cozy/releases/download/v1.1.0/Cozy-Browser-1.1.0-macOS-arm64.zip) remains available. Homebrew now installs the 1.2.0 Mac app instead. A browser edition you already installed with Homebrew stays in place but gets no further updates there. To move to the app, see [Switch from the Homebrew browser edition](#switch-from-the-homebrew-browser-edition). There is no new Mac browser ZIP in this release.

## New in 1.2.0

<p align="center"><img src="./media/cozy-release-flight.webp" width="420" alt="Mochi and the dormouse fly together on a purple paper plane."></p>

Carry a task's requester, due date and source link from the board into its chat. Use **Fleet view** to see chats across folders and answer questions or approve a command once from a card. Project and group defaults let you choose which Claude or Codex account to use.

Search inside a chat, schedule recurring requests, and review clearer approval cards. Open new pull requests and project servers from the chat list. Resume pet imports, adjust a saved pet's face and poses, and make peace with a requester character to start the task.

Cozy also improves Mac memory use and Windows saving and shutdown. Version history now has different illustrations for 1.0, 1.1 and 1.2. See [the release notes](https://github.com/ai-ext/cozy/releases/tag/v1.2.0) for details. The illustrations and recordings below retain their original version captions.

**Upgrading from 1.1.0?** On Mac, install the app from the DMG or with Homebrew and choose whether to import your browser data. On Windows, extract the new ZIP into a new folder. Supported installations can apply later releases in Cozy.

## First chat

To change the interface language, go to **Settings → General → Language**. If you see Korean, choose **설정 → 일반 → 언어 → English**.

1. **Install an AI tool.** Choose [Codex CLI](https://developers.openai.com/codex/cli/) or [Claude Code](https://code.claude.com/docs/en/quickstart). If you already have it, check its version under **Settings → General → Tool check**.
2. **Connect your account.** Choose **Settings → Codex → Sign in with ChatGPT** or **Settings → Claude → Sign in with Claude**.
3. **Open a project.** Click **Open folder**, then pick up an existing local conversation from the sidebar or choose **New chat**.

For a first task, try a question with a result you can check.

> Find the code that calculates shipping. Show me a table comparing what a customer pays just below the free-shipping threshold, exactly at the threshold, and just above it.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./media/workspace-dark.en.webp">
  <img src="./media/workspace-light.en.webp" width="100%" alt="Cozy with project chats on the left, a suggested code change and shipping comparison in the center, and project files on the right.">
</picture>

<sub>Workspace and feature demos use sample data in Cozy 1.0.5.</sub>

## Features

### Switch between chats

Open a conversation from the sidebar to give it a tab. While one agent works, you can draft a message or attach files in another tab.

- **+** starts a conversation in the current project or brings back your unsent draft.
- **×** closes the tab. The task keeps running, and you can reopen the chat from the sidebar.
- Each chat keeps its own draft and attachments. Reloading the same browser tab restores the chat tabs you had open.

### Attach a project file

Type <kbd>@</kbd> followed by part of a filename. After changing a shipping rule, for example, attach the matching test file to your next message.

<p align="center"><img src="./media/attach.en.gif" width="768" alt="Type @shipping and select shipping.test.js to attach it to the next message."></p>

### Review a proposed change

Choose **Review changes** in a reply to see which lines the agent wants to add and remove. Select the changes you want to apply. To ask for a revision, leave a comment on the relevant line and choose **Send comments**.

<img src="./media/review.en.gif" width="100%" alt="Review the free-shipping comparison in a diff and apply the selected change.">

<details>
<summary><strong>Video tour in Korean · Why was an order of exactly ₩30,000 charged for shipping?</strong></summary>

The walkthrough shows how one character in a comparison operator changes the result. It also covers attachments, review, the board and the agent team.

<p align="center">
  <a href="https://github.com/ai-ext/cozy/raw/refs/heads/main/media/cozy-tour.mp4"><img src="./media/cozy-preview.gif" width="100%" alt="Reenactment of the shipping bug and the one-character fix, with Korean captions."></a>
</p>
<p align="center">
  <a href="https://github.com/ai-ext/cozy/raw/refs/heads/main/media/cozy-tour.mp4"><strong>Download the tour · 51-second MP4</strong></a> · <a href="https://github.com/ai-ext/cozy/releases/latest">Latest release</a>
</p>

</details>

### Find chats that need a reply

Open **Board** to see which tasks are running and which ones need your input. Click a card to return to its chat. If you think of a follow-up while the agent is still working, use **Queue** to save it for the next turn.

<img src="./media/board.en.gif" width="100%" alt="Open a shopping cart task from the board, read the chat, and return to the board.">

### Check on your agents

In **Agent team**, each slime in the workroom represents an agent. Select one to see its assignment, status and conversation.

When Claude starts background subagents, the input area shows the running count. Open it to inspect a task or stop one while the others continue. After completion, reopen results from the activity on that reply. If Cozy is restarted, interrupted tasks are marked as stopped.

<img src="./media/team.en.gif" width="100%" alt="Select a slime in the workroom to see the agent’s role and progress.">

### Keep work moving

| If you want to… | Try this |
|---|---|
| Continue a long conversation in a fresh chat | Choose **Hand off to a new chat** to save a summary to a file. You can also use it with another agent. |
| Try a different approach without disturbing your current changes | In a Git project, use **Chat location** to create a separate worktree. |
| Show an agent a failing test | Use **Run task** to run the test, then attach the output to your next request. |
| Investigate a failed GitHub Actions run | Open **GitHub → Actions → Analyze failure** to review the bot's findings. Choose **Start fix** to work in a separate worktree. |

### Chat commands

Type `/help` in the composer to see the commands available in the current chat.

| Task | Commands |
|---|---|
| Choose a model, reasoning effort or fast mode | `/model` · `/effort` · `/fast` |
| Check your account connection and permissions | `/status` · `/permissions` |
| Register an MCP server or check its connection | `/mcp` |
| Review changes, fork a chat or export it | `/review` · `/fork` · `/export` |
| Jump to recent subagent activity | `/agents` |
| Add a connected app to a Codex chat | `/apps` |

If you use several Claude accounts, check the account in the composer before starting a review. Forking a conversation preserves the Claude account pinned to the original chat.

## Mochi

<p align="center"><img src="./media/mochi-walk.gif" width="512" alt="Mochi walks across the page, turns around and trots back."></p>

Click Mochi to pet the cat, or drag to move. **Right-click → Throw** lets you choose what happens when you let go. On a touchscreen, tap Mochi to open the menu.

| Mode | Release while moving quickly | Place Mochi precisely |
|---|---|---|
| **Normal** (default) | Mochi lands briefly and stays where you let go. | Release at the desired spot. |
| **Rough** | A faster flick sends Mochi farther. Mochi bounces off walls and hops once on landing. | Pause briefly before letting go. |

<p align="center"><img src="./media/mochi-throw.en.gif" width="100%" alt="The same drag in Normal and Rough. Mochi stops at the drop point in Normal and flies across the workspace in Rough."></p>

<sub>Recorded in Cozy 1.0.5 with the same starting position and release speed. Mochi may move a little to avoid covering text or controls.</sub>

Right-click Mochi and choose **Energy** to select **Calm**, **Normal** or **Lively**. Mochi can yawn, groom, dash and chase its tail while idle. **Hit mode** adds six tools, combos and a 30-second time attack. Press Esc to return to petting. Reduced motion suppresses the extra movement.

In the pet window, choose **Choose a pet → Import a new pet** and add a PNG, JPEG or WebP. You can mark the face, upload a pose sheet or ask **Make poses with AI** to create one. AI pose generation sends the picture to the selected chat tool. Review the result before applying it. Imported pets are stored on this computer. Single-picture animation is approximate, and props may not line up with every pet.

Change Mochi's size in the care menu. Under **Settings → Pet·team view**, you can rename Mochi, turn the meow on or off, or hide the pet.

## MCP

**Choose User-wide (user scope) to share a server across accounts for the same provider.** Claude and Codex store their settings separately. To use a server with both, add it once for each provider.

1. Type `/mcp` and click **Manage MCP servers**, or open **Settings → MCP**.
2. Choose **Provider** and **Scope**. For **Selected account**, choose a **Target account** you've added to Cozy.
3. Enter the server name and server URL, or configuration JSON for one server. Click **Add MCP**.
4. Choose the account that will use the server, then use **Check connection and authenticate**. You can cancel sign-in and try again. Run `/mcp` in the chat to confirm which tools are available.

| Scope | Where it applies | Where the configuration lives |
|---|---|---|
| **User-wide** | All accounts and projects for one provider | The provider's user settings. An external CLI that reads the same settings can also use the server. |
| **Selected account** | One account added to Cozy | That account's Cozy profile. Your current chat keeps its account. |
| **Current project** | The open project | The project configuration may be shared with teammates. Keep secrets out of it. |
| **Current project · this computer (Claude)** | One project and the selected Claude account | Your private settings on this computer. Available for Claude only. |

<details>
<summary><strong>What goes in the server configuration JSON?</strong></summary>

Enter the name in **Server name**. In **Server configuration JSON**, paste the object for one server inside `mcpServers`. Replace this example URL with the address from a server you trust.

```json
{
  "url": "https://example.com/mcp"
}
```

</details>

For Slack, use the official Slack plugin in Claude. Codex may need an OAuth app registered in advance. Follow the Slack connection help in Cozy. Entering a server URL alone does not create a Slack app or sign you in.

Separate configuration directories don't sync automatically. A server may still need authorization for each account or approval for a project. See [MCP connections](#mcp-connections) for help.

## Claude Code Mode

In **Settings → Experimental features**, choose **Use CLI default**, **Off** or **Request on**. The setting applies to your next request and leaves your global Claude Code settings unchanged. Cozy turns Code Mode off for read-only, planning and analysis-only requests.

**Request on** asks Claude Code to enable the feature. Click the status in the chat to see what happened.

| Status | Meaning |
|---|---|
| REPL tool available | Claude listed the REPL among the tools available for this request. |
| Use confirmed | Claude called the REPL in this conversation. Check the reply for the result. |
| Running with ordinary tools | Claude reported that it was using its regular tools. |
| Not confirmed | The reply didn't provide enough information to verify REPL use. The chat can still continue. |

<details>
<summary><strong>Check compatibility and resume an existing chat</strong></summary>

Cozy shows the installed CLI version, the model selected in the chat and the model Claude reported in its response. A model alias alone doesn't establish compatibility.

- Check the current [Claude Code Mode requirements](https://code.claude.com/docs/en/code-mode#requirements) and update Claude Code before enabling it. Windows also needs Git for Windows.
- Check the installed CLI and the selected model under **Settings → General → Tool check** and in the chat. Availability depends on the CLI version, account, connection and organization policy.
- When resuming, try to keep the same model, connection and Code Mode setting. Starting with [Claude Code 2.1.339](https://github.com/anthropics/claude-code/releases/tag/v2.1.339), resuming with Code Mode off can permanently switch a session to ordinary tools.
- If the chat won't resume, read the error message. If Claude suggests compacting, run `/compact`. You can also switch back to the previous model. Cozy doesn't automatically resend a failed request.

</details>

> **Settings → Experimental features** also describes work in progress on bots and the board.

## Update

- **Mac from 1.1.0 or earlier.** Download the [1.2.0 DMG](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Tauri-1.2.0-macOS-arm64.dmg), copy **Cozy Tauri.app** to Applications and open it. The new app asks about importing browser data. Reconnect accounts and review schedules, bots and approval rules. If you installed the browser edition with Homebrew, see [the steps below](#switch-from-the-homebrew-browser-edition).
- **Windows from 1.1.0 or earlier.** Quit the old version, extract the [1.2.0 ZIP](https://github.com/ai-ext/cozy/releases/download/v1.2.0/Cozy-Browser-1.2.0-Windows-x64.zip) into a new folder and launch it under the same Windows user account to keep your chats and settings.
- **Future releases from 1.2.0.** Open **Settings → Updates → Check for updates**. Supported Mac app and Windows ZIP installations can choose **Update now** or **Later**. Cozy verifies the downloaded file. Apply updates when running work has finished. Unsupported installation locations show a reason and the official release link.

### Mac app installed with Homebrew

Finish running work and quit with <kbd>⌘</kbd> + <kbd>Q</kbd> first. Then run these commands.

```sh
brew update
brew upgrade --cask ai-ext/cozy/cozy
```

You can also update in Cozy. Homebrew checks the installed app's version and does not install the same version again.

### Switch from the Homebrew browser edition

`brew upgrade` does not turn the 1.1.0 browser edition into the app. Install the app separately, then remove the old edition.

1. Finish running work and stop the browser edition with <kbd>Ctrl</kbd> + <kbd>C</kbd> in its terminal.
2. Install the app.

   ```sh
   brew update
   brew install --cask ai-ext/cozy/cozy
   ```

3. Open **Cozy Tauri.app**, choose whether to import your browser data, and check your chats and settings. Accounts, schedules, bots and approval rules need to be set up again.
4. Run `git worktree list` in your projects. If a path contains `Cellar/cozy`, keep the browser edition because removing it deletes that folder. Otherwise, remove only that edition when you no longer need it.

   ```sh
   brew uninstall --formula cozy
   ```

Do not use `brew uninstall ai-ext/cozy/cozy` for step 4. That name now refers to the new app and removes it.

### Mac app installed from the DMG

If **Cozy Tauri.app** is already in Applications, `brew install --cask` stops and leaves it unchanged. You can keep updating in Cozy without Homebrew. To manage it with Homebrew, first make sure **Settings → Updates** shows no newer version, then run these commands.

```sh
brew tap ai-ext/cozy https://github.com/ai-ext/cozy.git
brew install --cask --adopt ai-ext/cozy/cozy
```

The last command registers the app you have and does not replace it. If the app is older, update it in Cozy first. Homebrew would otherwise record it as current and skip the upgrade.

## Uninstall

Finish running work first. Quit the Mac app with <kbd>⌘</kbd> + <kbd>Q</kbd>, or stop the Windows edition with <kbd>Ctrl</kbd> + <kbd>C</kbd> in its terminal.

- **Mac app.** Remove **Cozy Tauri.app** from Applications. If you installed it with Homebrew, run `brew uninstall --cask ai-ext/cozy/cozy` instead.
- **Windows ZIP.** Remove only the extracted Cozy folder. Keep your project folders.
- **Previous Homebrew browser edition.** Quit it, then run `brew uninstall --formula cozy` if you no longer need it. Keep its folder if it contains project worktrees.

Chats, settings and drafts stay in the edition's separate data folder. Check **Settings → About → Data folder → Open folder** and back up anything you need before removing data. Uninstalling Cozy does not remove MCP servers registered in your Claude or Codex settings.

## Troubleshooting

### MCP connections

The tools available in a chat depend on its permissions. Claude skips MCP servers from settings in planning and analysis-only requests. In a read-only chat, check whether Claude can load settings for that folder. Only grant access to projects you trust.

| Status | What to do |
|---|---|
| Connected | No further sign-in is needed. |
| Authentication required | Click **Authenticate** and finish in your browser. On Windows, keep the Claude sign-in window open until it finishes. |
| Executable missing | Check the installation path of the executable in the server configuration. |
| Disabled or Project approval required | Check the server's approval and enabled status in Claude Code. |

After browser authentication, Cozy checks the connection again. If the browser doesn't return automatically, paste the callback URL only when Claude Code asks for it, in the field for that server. Keep callback URLs out of chats and public issues because they can contain credentials.

### Installation and startup

<details>
<summary><strong>Why does macOS show a warning the first time I open Cozy?</strong></summary>

Cozy Tauri.app is ad hoc signed and has not been notarized by Apple. Download the DMG from the [official release](https://github.com/ai-ext/cozy/releases/tag/v1.2.0) and compare its SHA-256 with [SHA256SUMS](https://github.com/ai-ext/cozy/releases/download/v1.2.0/SHA256SUMS).

```sh
shasum -a 256 Cozy-Tauri-1.2.0-macOS-arm64.dmg
```

If the hash differs or macOS reports damage or malware, stop. If macOS blocks launch, keep its security protections in place and [report the exact message](https://github.com/ai-ext/cozy/issues). [Apple's app security guidance](https://support.apple.com/en-us/102445) explains these warnings.

</details>

<details>
<summary><strong>The Windows browser did not open. How do I start Cozy?</strong></summary>

Copy the full address starting with `http://127.0.0.1` from the Windows terminal, including the port number, and open it in your browser. If no terminal appeared, open PowerShell in the extracted folder and run the following command.

```powershell
.\node.exe .
```

On Mac, launch **Cozy Tauri.app** from Applications. It opens its own window and does not need a browser tab or a terminal command.

</details>

## Get help

[Open an issue](https://github.com/ai-ext/cozy/issues) with the steps to reproduce the problem, your operating system and the Cozy version. Use **Settings → About → Copy version info** to collect version details. Remove personal information and secrets from screenshots and logs before posting.

<p align="center"><img src="./media/cozy-release-letter.webp" width="180" alt="The paper plane changes hands."> <img src="./media/cozy-release-flight.webp" width="180" alt="Mochi and the dormouse fly together."></p>

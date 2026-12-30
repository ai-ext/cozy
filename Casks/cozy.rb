cask "cozy" do
  version "1.2.0"
  sha256 "bce5b96d0beef9f9a880f5317cb2095a1dc8e632afb1bb1e0a6d19d0ed164b83"

  url "https://github.com/ai-ext/cozy/releases/download/v#{version}/Cozy-Tauri-#{version}-macOS-arm64.dmg"
  name "Cozy"
  desc "Desktop workspace for Claude Code and Codex"
  homepage "https://github.com/ai-ext/cozy"

  # 앱 안의 업데이트가 설치된 앱을 직접 바꾼다.
  auto_updates true
  depends_on arch: :arm64
  # 앱에 든 Node.js가 macOS 13.5 이상을 요구한다.
  depends_on macos: :ventura

  app "Cozy Tauri.app"
end

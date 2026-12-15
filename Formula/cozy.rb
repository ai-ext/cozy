class Cozy < Formula
  desc "Local browser workspace for Claude Code and Codex"
  homepage "https://github.com/ai-ext/cozy"
  version "1.0.5"
  url "https://github.com/ai-ext/cozy/releases/download/v#{version}/Cozy-Browser-#{version}-macOS-arm64.zip"
  sha256 "5fdfb1ca97b3f08be05a4eabad3ad836bc3e89fc82575306764dee0547ace593"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    (bin/"cozy").write <<~SH
      #!/bin/bash
      cd "#{libexec}" || exit 1
      exec ./node . "$@"
    SH
  end

  test do
    assert_predicate bin/"cozy", :executable?
    assert_equal version.to_s, shell_output("#{libexec}/node -p \"require('#{libexec}/package.json').version\"").strip
  end
end

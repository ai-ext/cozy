class Cozy < Formula
  desc "Local browser workspace for Claude Code and Codex"
  homepage "https://github.com/ai-ext/cozy"
  version "1.0.2"
  url "https://github.com/ai-ext/cozy/releases/download/v#{version}/Cozy-Browser-#{version}-macOS-arm64.zip"
  sha256 "0b942cc8ade784cb019c622f5a9fcdf34fbd7651c5849b70e67534d614eea274"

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

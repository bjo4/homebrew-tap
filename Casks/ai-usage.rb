cask "ai-usage" do
  version "1.7.0"
  sha256 "874807064f143bf878d3235386479488598e71542da579f03c016e136fa23ca7"

  url "https://github.com/bjo4/ai-usage-bar/releases/download/v#{version}/AI-Usage-#{version}.zip"
  name "AI Usage"
  desc "Menu bar quota monitor for Claude Code, Codex and Antigravity CLI accounts"
  homepage "https://github.com/bjo4/ai-usage-bar"

  depends_on macos: ">= :sonoma"

  app "AI Usage.app"

  # The app is ad-hoc signed and not notarized by Apple: remove the quarantine flag so that it opens.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/AI Usage.app"]
  end

  uninstall quit: "io.github.ai-usage-bar"

  zap trash: [
    "~/.cache/ai-usage",
    "~/Library/Preferences/io.github.ai-usage-bar.plist",
  ]

  caveats <<~EOS
    The commands that go with it (claude-as, codex-alt, ai-auto…): brew install bjo4/tap/ai-usage-bar
  EOS
end

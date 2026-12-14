cask "ai-usage" do
  version "1.1.0"
  sha256 "bf589732eedb2fc78d4940f216d8bf416f5340a3e0b0a90ccc9464c6b6e7b8ca"

  url "https://github.com/bjo4/ai-usage-bar/releases/download/v#{version}/AI-Usage-#{version}.zip"
  name "AI Usage"
  desc "Menu bar quota monitor for Claude Code, Codex and Antigravity CLI accounts"
  homepage "https://github.com/bjo4/ai-usage-bar"

  depends_on macos: ">= :sonoma"

  app "AI Usage.app"

  # App 只有 ad-hoc 簽章、沒有經過 Apple 公證：移除下載隔離標記，才能直接開啟
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/AI Usage.app"]
  end

  uninstall quit: "io.github.ai-usage-bar"

  zap trash: [
    "~/.cache/ai-usage",
    "~/Library/Preferences/io.github.ai-usage-bar.plist",
  ]

  caveats <<~EOS
    搭配多帳號指令：brew install bjo4/tap/ai-usage-bar
  EOS
end

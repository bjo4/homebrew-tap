class AiUsageBar < Formula
  desc "Multi-account switching and quota checks for Claude Code, Codex and Antigravity CLI"
  homepage "https://github.com/bjo4/ai-usage-bar"
  url "https://github.com/bjo4/ai-usage-bar/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "425764052c4e2e32855c25cf2d8e1bda9ac8a9b41e07769725cb160e9c58555c"
  license "MIT"

  depends_on :macos
  uses_from_macos "python"

  def install
    libexec.install "bin", "src", "shell"
    %w[ai-usage claude-usage codex-usage agy-account].each { |f| bin.install_symlink libexec/"bin"/f }
    pkgshare.install_symlink libexec/"shell/ai-usage.zsh", libexec/"shell/ai-usage.bash"
    pkgshare.install "config.example.json"
  end

  def caveats
    <<~EOS
      把多帳號指令（claude-as、codex-alt、agy-auto…）加到 zsh：
        echo 'source "#{opt_pkgshare}/ai-usage.zsh"' >> ~/.zshrc

      帳號設定檔：~/.config/ai-usage/config.json（範例：#{opt_pkgshare}/config.example.json）
      所有帳號一起看：ai-usage（持續更新：ai-usage watch；用量記錄：ai-usage log）
      Claude Code 狀態列：ai-usage statusline --install
      選單列 App：brew install --cask bjo4/tap/ai-usage
    EOS
  end

  test do
    assert_match "ai-usage", shell_output("#{bin}/ai-usage --help")
    assert_match "ai-usage.zsh", shell_output("#{bin}/ai-usage init zsh")
    assert_equal "personal", shell_output("#{bin}/claude-usage --default").strip
    assert_equal "personal", shell_output("#{bin}/codex-usage --default").strip
  end
end

class AiUsageBar < Formula
  desc "Multi-account switching and quota checks for Claude Code, Codex and Antigravity CLI"
  homepage "https://github.com/bjo4/ai-usage-bar"
  url "https://github.com/bjo4/ai-usage-bar/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "38d37af38f86b2239a2d507dc4a508aa03e18f071f3870a36d9b38c66f4ed4eb"
  license "MIT"

  depends_on :macos
  uses_from_macos "python"

  def install
    libexec.install Dir["bin/*"]
    %w[claude-usage codex-usage agy-account].each { |f| bin.install_symlink libexec/f }
    pkgshare.install "shell/ai-usage.zsh", "config.example.json"
  end

  def caveats
    <<~EOS
      把多帳號指令（claude-as、codex-alt、agy-auto…）加到 zsh：
        echo 'source "#{opt_pkgshare}/ai-usage.zsh"' >> ~/.zshrc

      帳號設定檔：~/.config/ai-usage/config.json（範例：#{opt_pkgshare}/config.example.json）
      選單列 App：brew install --cask bjo4/tap/ai-usage
    EOS
  end

  test do
    assert_equal "personal", shell_output("#{bin}/claude-usage --default").strip
    assert_equal "personal", shell_output("#{bin}/codex-usage --default").strip
  end
end

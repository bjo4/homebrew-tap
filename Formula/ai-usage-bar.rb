class AiUsageBar < Formula
  desc "Multi-account switching and quota checks for Claude Code, Codex and Antigravity CLI"
  homepage "https://github.com/bjo4/ai-usage-bar"
  url "https://github.com/bjo4/ai-usage-bar/archive/refs/tags/v1.8.0.tar.gz"
  sha256 "099f6763cd7a4ead8dd960ec362d92dd384336c7f322afa154d370020a632c9e"
  license "MIT"

  depends_on :macos
  uses_from_macos "python"

  def install
    libexec.install "bin", "src", "shell"
    %w[ai-usage claude-usage codex-usage agy-account].each { |f| bin.install_symlink libexec/"bin"/f }
    pkgshare.install_symlink libexec/"shell/ai-usage.zsh", libexec/"shell/ai-usage.bash",
                             libexec/"shell/ai-usage.fish"
    pkgshare.install "config.example.json"
  end

  def caveats
    <<~EOS
      Add the multi-account commands (claude-as, codex-alt, agy-auto, ai-auto…) to your shell:
        zsh:   echo 'source "#{opt_pkgshare}/ai-usage.zsh"' >> ~/.zshrc
        bash:  echo 'source "#{opt_pkgshare}/ai-usage.bash"' >> ~/.bashrc
        fish:  echo 'source "#{opt_pkgshare}/ai-usage.fish"' >> ~/.config/fish/config.fish

      Accounts and options: ~/.config/ai-usage/config.json (example: #{opt_pkgshare}/config.example.json)
      Every account in one table: ai-usage (keeps updating: ai-usage watch; history: ai-usage log)
      Claude Code status line: ai-usage statusline --install
      Menu bar app: brew install --cask bjo4/tap/ai-usage
      中文介面：在設定檔加上 "lang": "zh"
    EOS
  end

  test do
    assert_match "ai-usage", shell_output("#{bin}/ai-usage --help")
    %w[zsh bash fish].each do |sh|
      line = shell_output("#{bin}/ai-usage init #{sh}")
      assert_match "ai-usage.#{sh}", line
      file = line.strip.delete_prefix("source ").delete("'\"")
      assert File.exist?(file), "#{file} (printed by `ai-usage init #{sh}`) does not exist"
    end
    assert_equal "ai-usage #{version}", shell_output("#{bin}/ai-usage --version").strip
    assert_equal "personal", shell_output("#{bin}/claude-usage --default").strip
    assert_equal "personal", shell_output("#{bin}/codex-usage --default").strip
  end
end

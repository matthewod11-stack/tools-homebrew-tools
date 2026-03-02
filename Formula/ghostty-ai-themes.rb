class GhosttyAiThemes < Formula
  desc "Per-surface theme switching for AI CLI tools in Ghostty"
  homepage "https://github.com/matthewod11-stack/ghostty-ai-themes"
  url "https://github.com/matthewod11-stack/ghostty-ai-themes/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "d4135da73b97485e5057f2ad3a6e995cb6df83ac3c38135b7ca01bbc0cacf0d2"
  license "MIT"

  def install
    share.install "ghostty-ai-themes.zsh"
    share.install "config.example.yml"
  end

  def caveats
    <<~EOS
      Add this to your ~/.zshrc:

        source "#{HOMEBREW_PREFIX}/share/ghostty-ai-themes.zsh"

      Then create your config:

        mkdir -p ~/.config/ghostty-ai-themes
        cp "#{HOMEBREW_PREFIX}/share/config.example.yml" ~/.config/ghostty-ai-themes/config.yml

      Edit config.yml to map your AI tools to Ghostty themes.
    EOS
  end
end

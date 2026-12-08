class Deck < Formula
  desc "Terminal multiplexer with first-class support for coding agents"
  homepage "https://github.com/marcosmoura/deck"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/marcosmoura/deck/releases/download/v0.4.0/deck-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "f8d7293cd914cee8054b6a83cdb5e8556c19a4a67ea0b6fb028a07f0874778eb"
    end
    on_intel do
      url "https://github.com/marcosmoura/deck/releases/download/v0.4.0/deck-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "f8359a24b735a9767c6db4f8805d95d0ac178d2993274e32c22eaab6e0f1f1e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marcosmoura/deck/releases/download/v0.4.0/deck-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9b045c7c37e0fedd708ff03e57cbfe28a7f8ba357c5289251f281d90cd7c197"
    end
    on_intel do
      url "https://github.com/marcosmoura/deck/releases/download/v0.4.0/deck-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3839c3f19c4f8b9c0ba801b0f4587ec85a0297e7ccb9626f471b3775004749f8"
    end
  end

  def install
    bin.install "deck"
  end

  def caveats
    <<~EOS
      To see what Claude Code and OpenCode are doing in the sidebar, run once:
        deck hooks install claude opencode

      To teach them to drive deck (open terminals, read and wait for them), run once:
        deck skills install claude opencode

      After upgrading deck, hand a running daemon over to the new version, keeping what
      runs in it:
        deck upgrade
      and refresh the skill:
        deck skills install claude opencode
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deck --version")
  end
end

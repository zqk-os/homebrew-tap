class Zqk < Formula
  desc "Git-backed task memory, polyglot AST search, and pre-commit gates for AI agents"
  homepage "https://zqk.dev"
  version "0.15.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_darwin_arm64.tar.gz"
      sha256 "5313454766847c6ecb337ed1e6cf67a293c88051e6df31d60dab63d2e3f656dc"
    else
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_darwin_amd64.tar.gz"
      sha256 "037d59de51c1c738a5b5d764c5768d95c350db8bf0beff4757c2d1f6bac76a01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_linux_arm64.tar.gz"
      sha256 "a7bb1970e61ba6111cd09ae6cafc3cde4186e778360b54b9624d33af1cbde492"
    else
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_linux_amd64.tar.gz"
      sha256 "4ef3abf89acd90c9c78cca7ee794b722317c4d6cd771021e6edfb9f2a721c13e"
    end
  end

  def install
    bin.install "zqk"
    bin.install_symlink "zqk" => "zgrep"
  end

  def caveats
    <<~EOS
      Choose how to scope your ZQK Knowledge Kernel:

      1. Project-Based (Recommended for teams & isolated repos):
         cd your-repo && zqk prime && zqk system agent-onboard --apply
         Keeps .zqk/ scoped to one repository—smaller, focused graphs and Git-portable state.

      2. User-Home (Single kernel across multiple folders):
         cd ~ && zqk prime && zqk system agent-onboard --apply
         Manages a wider breadth of folders from ~/.zqk/ (run `zqk system check --auto-remedy`
         periodically to maintain kernel hygiene and performance).
    EOS
  end

  test do
    system "#{bin}/zqk", "--help"
  end
end

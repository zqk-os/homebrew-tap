class Zqk < Formula
  desc "Git-backed task memory, polyglot AST search, and pre-commit gates for AI agents"
  homepage "https://zqk.dev"
  version "0.11.11"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_darwin_arm64.tar.gz"
      sha256 "0e4a60f299dd67d589250916f15cdcfec7253e140345e599b2aa410c1c0f14f9"
    else
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_darwin_amd64.tar.gz"
      sha256 "885c4bfaae29da30b20b80764c60a050ae2b3c37ae1d308ebf9ffe9abeae18e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_linux_arm64.tar.gz"
      sha256 "1555bbdef6b28c8507f0e9ac4c979a1bbbc6aeffbf485c2f8e36c786661eb6d4"
    else
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_linux_amd64.tar.gz"
      sha256 "c7bf679691104e9ab3fbf77c331ffe0593f3e421b710dfa5c9a5e93c6f39feed"
    end
  end

  def install
    bin.install "zqk"
  end

  test do
    system "#{bin}/zqk", "--help"
  end
end

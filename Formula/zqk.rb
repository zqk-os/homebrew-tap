class Zqk < Formula
  desc "Kernel and orchestration CLI for AI-human hybrid software engineering"
  homepage "https://zqk.dev"
  version "0.15.9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_darwin_arm64.tar.gz"
      sha256 "ad34a19c49551c06e125a74da4c94893de8d96ffc1ac43bafd8aaf735a0f8d23"
    else
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_darwin_amd64.tar.gz"
      sha256 "7b063deb6431edabfc7bc48ab6cce52f023718b9d4742614cba9852647606cd9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_linux_arm64.tar.gz"
      sha256 "1f9009d8d6f48bef10af2f0aa74e768c7a62729397c7b83492e90e0b84d00be5"
    else
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_linux_amd64.tar.gz"
      sha256 "53a8eae8e34ecf70fec7d7019915ee7a33dfa3f93b9e0b7e46a44db56074be8e"
    end
  end

  def install
    bin.install "zqk"
    bin.install_symlink "zqk" => "zgrep"
  end

  def caveats
    <<~EOS
      To initialize the OS/arch-scoped binary store (~/.zqk/<os>-<arch>/bin)
      and active ~/.zqk/bin symlink, run:
        zqk system upgrade

      Add ~/.zqk/bin to your PATH to use the active OS/arch binary store:
        export PATH="$HOME/.zqk/bin:$PATH"
    EOS
  end

  test do
    system "#{bin}/zqk", "--help"
  end
end

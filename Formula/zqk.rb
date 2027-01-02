class Zqk < Formula
  desc "Kernel and orchestration CLI for AI-human hybrid software engineering"
  homepage "https://zqk.dev"
  version "0.15.10"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_darwin_arm64.tar.gz"
      sha256 "8412807e3e4197f01a502d3e7be61fad88149d9604801b1243eeb53409bb346c"
    else
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_darwin_amd64.tar.gz"
      sha256 "d417c6d847b607761fed1a8bd1302677393dd55ad687598b5d8066d7a4022500"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_linux_arm64.tar.gz"
      sha256 "c62926e03d0a3a3b245d712788274753c12e11f5a700e6bad12e70688834e9b3"
    else
      url "https://github.com/zqk-os/zqk/releases/download/v#{version}/zqk_#{version}_linux_amd64.tar.gz"
      sha256 "7025a5b88fe93430027cb8a07a8d6dd4ca74fbc98c358e7cb81fbb4bd3e6f9b1"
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

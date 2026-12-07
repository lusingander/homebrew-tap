class Lpx < Formula
  desc "Terminal Animated GIF Viewer"
  homepage "https://github.com/lusingander/lpx"
  version "0.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lusingander/lpx/releases/download/v0.1.1/lpx-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "1446f7e3605b9b87cc0ae3e135cb9710557a0c4b682affe1b072ad430f16fae6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lusingander/lpx/releases/download/v0.1.1/lpx-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "83343f52d15088c73c65764362b66eb2e6fd36be053ccf9f15eccac95df74351"
    end
  end

  def install
    bin.install "lpx"
  end
end

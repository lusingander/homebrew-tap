class Sauva < Formula
  desc "Terminal Unicode Explorer"
  homepage "https://github.com/lusingander/sauva"
  version "0.8.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lusingander/sauva/releases/download/v0.8.0/sauva-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "ffbd8ac781c3cf2a59cc3d14227ccae922810aad9734cf5f3c30613ee864da8a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lusingander/sauva/releases/download/v0.8.0/sauva-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "3588fce1dd844b644c452548ed8e9c003963139af5dfe04e0a2f67bb21c05a96"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lusingander/sauva/releases/download/v0.8.0/sauva-0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7d2bb8bcb472a90dd8692d179e14fc82a1a0e3010b9304ba16ae2066c7149277"
    end
  end

  def install
    bin.install "sauva"
  end
end

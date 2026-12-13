class Sauva < Formula
  desc "Terminal Unicode Explorer"
  homepage "https://github.com/lusingander/sauva"
  version "0.9.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lusingander/sauva/releases/download/v0.9.0/sauva-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "2e5edc5bc41eb89f52847e0f93221aa1142c7e4029ec0c03d703759c6cfae08e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lusingander/sauva/releases/download/v0.9.0/sauva-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "481c890a319867c4e92e7c9c6d1942fe1682030a8aa8589884fe180e1602d5fc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lusingander/sauva/releases/download/v0.9.0/sauva-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d75f499fdcf8c7f7e6f48b68285b59000a8154ec1c2ae4ea31172c7dbd22466"
    end
  end

  def install
    bin.install "sauva"
  end
end

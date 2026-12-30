class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.120230.9fda84f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-120230-9fda84f/marvel-darwin-arm64"
    sha256 "b1e2b3636d681ef1725a4c0105a2713e93d242a9b62826410e16e2a49e6f558a"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-120230-9fda84f/marvel-darwin-amd64"
    sha256 "ae1a351515b8b323c02e71dd0863cb2d90138a8116c3bc0ea8bd22aa6b077163"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-120230-9fda84f/marvel-linux-arm64"
    sha256 "262209909485f15b130ee094bac7f6d48ca3d243f7db4a2ec0b6c569eb0f0116"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-120230-9fda84f/marvel-linux-amd64"
    sha256 "beac2c0a8f6cd0b39d41ad9eba034b45d689e6652b94ed05212f99a8ec52c8f7"
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "marvel-darwin-arm64" => "marvel"
    elsif OS.mac?
      bin.install "marvel-darwin-amd64" => "marvel"
    elsif OS.linux? && Hardware::CPU.arm?
      bin.install "marvel-linux-arm64" => "marvel"
    elsif OS.linux?
      bin.install "marvel-linux-amd64" => "marvel"
    end
  end

  test do
    assert_match "marvel", shell_output("#{bin}/marvel version 2>&1")
  end
end

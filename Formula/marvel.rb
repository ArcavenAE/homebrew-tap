class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.171333.6047422"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-171333-6047422/marvel-darwin-arm64"
    sha256 "169ad2dd3adcd18227019a4d10c6ac523aee6c055801ea7d9dcbc483f416d219"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-171333-6047422/marvel-darwin-amd64"
    sha256 "383e4f4262bfafc10fc860d154a2428c52d26e8e8051ef1a7a0da34e3d0ffc32"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-171333-6047422/marvel-linux-arm64"
    sha256 "c9061f79e823ab42cecae12d6ca9be522af6c7ed5f2eddaa24bf9b1bcb2a2a3f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-171333-6047422/marvel-linux-amd64"
    sha256 "7922359b1fa971d99d1512d0f8d273b7fef9be2d08e7256b348943f743fb0026"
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

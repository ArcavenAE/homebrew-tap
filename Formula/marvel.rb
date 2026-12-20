class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261220.040405.887d3b5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261220-040405-887d3b5/marvel-darwin-arm64"
    sha256 "636c61ff5ac12f143245899e53e284c13378186e3156bb63da80986077309803"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261220-040405-887d3b5/marvel-darwin-amd64"
    sha256 "62c607f4c9f9166b82f487372205afc61df377c2f493201cd1fc34a3503c9bd0"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261220-040405-887d3b5/marvel-linux-arm64"
    sha256 "2b14303cd749019ab3bf7d4d1876801a267d1354283d2ad9c42f87633a076705"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261220-040405-887d3b5/marvel-linux-amd64"
    sha256 "5a8ea9f22220b8a5584466c17393d47dd554ce166b9b84a5ede609391b8d1333"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.201756.3aa0c58"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-201756-3aa0c58/marvel-darwin-arm64"
    sha256 "a558d1eeb0bea624b97dbfc98a4beae0838a9c580cefc1e272bb875dba78abe6"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-201756-3aa0c58/marvel-darwin-amd64"
    sha256 "857e6bbcca3a9ef18e37a02143bc66dbb83f10e36cca28dd62cf0721a2f5c334"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-201756-3aa0c58/marvel-linux-arm64"
    sha256 "0cb78d3e8be3d3925225761f4ba8f86c01617f8d6340e23c879581f2d299fdcd"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-201756-3aa0c58/marvel-linux-amd64"
    sha256 "3857bfe170de0e38dbccdb07cef06a4b1b4dcfab723e1ec45262a34204ac9706"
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

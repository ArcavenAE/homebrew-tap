class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261130.031556.cd536da"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-031556-cd536da/marvel-darwin-arm64"
    sha256 "7b9d58d9576241452527792b0bfd83d8844982b1d224287e7b9ff96d9b0980b9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-031556-cd536da/marvel-darwin-amd64"
    sha256 "5ac274f65cdbf116d47d114e4bd1123981d5eaa0865582502ae52c756543a1b7"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-031556-cd536da/marvel-linux-arm64"
    sha256 "c8136ddf7c83ceab9ec8a3911cb2c7d18b7868e1086e9882569014d156b50865"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-031556-cd536da/marvel-linux-amd64"
    sha256 "01b816dfa76a01c4f594a4854334bc58c7a671160983e6daa518f94c90bb9e76"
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

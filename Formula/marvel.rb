class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.170838.39a0b04"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-170838-39a0b04/marvel-darwin-arm64"
    sha256 "8f248831009bc721a0750f1a94efca39ae0f73665539340caa948a69e448cead"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-170838-39a0b04/marvel-darwin-amd64"
    sha256 "9b857ccdce06dd77e19a345e2fcf28e7fece81a8994a3c10fadaec6a91cdc4b4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-170838-39a0b04/marvel-linux-arm64"
    sha256 "a94d5c31efcd9d6252333ac7e7f4aeac25de8cf18042216a0376ae54ab786462"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-170838-39a0b04/marvel-linux-amd64"
    sha256 "996ba95fb54852d470dd9e255a86513535bbd3c87b7b554bc5984b766a68ea45"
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

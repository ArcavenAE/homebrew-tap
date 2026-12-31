class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.113938.8ebd2c3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-113938-8ebd2c3/marvel-darwin-arm64"
    sha256 "d3f0713ca4716504d690bd2783c06377b608b5b3f77b5f9af5ebe33fbfce0af5"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-113938-8ebd2c3/marvel-darwin-amd64"
    sha256 "8958bf97d93b3c13929b15378765143581a9d1d15a4859d81f189a828db72195"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-113938-8ebd2c3/marvel-linux-arm64"
    sha256 "592ed2d4c6e17e875d074e45986dde2b71b2b00a101dca6de5646c00f419ea73"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-113938-8ebd2c3/marvel-linux-amd64"
    sha256 "de32672afed027700d80d0979f6144e55a2ef6b6291f6cd3c9458c2749dbc2db"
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

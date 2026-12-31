class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.200233.f89b5b7"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-200233-f89b5b7/marvel-darwin-arm64"
    sha256 "5edc1346e820b190f629283277d6abffb4a9ecb189f4bf8c369bad520560bf9c"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-200233-f89b5b7/marvel-darwin-amd64"
    sha256 "584fd1d74fe152320ff3028a555c2a525b690e78826a7dbc146633bb2ff65d52"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-200233-f89b5b7/marvel-linux-arm64"
    sha256 "b6fe8b6560b8ab4fc11b0522a37726b94d2d5f2f77e84a4aa40df4a80ea4d2ff"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-200233-f89b5b7/marvel-linux-amd64"
    sha256 "56f0c7f660bd36b1bc31afa0b52b5919018f659b368fdbebe1a540235808c469"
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

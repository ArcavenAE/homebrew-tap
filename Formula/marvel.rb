class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.044203.cea848a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-044203-cea848a/marvel-darwin-arm64"
    sha256 "e0e89cb149d596b56c27bcd0e1d8155a2f124cc804b2ac46de426f743afd6f75"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-044203-cea848a/marvel-darwin-amd64"
    sha256 "c6da92daa2190e37151fb7efc51adabd413db3c945169e2237c5281c04ff34f1"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-044203-cea848a/marvel-linux-arm64"
    sha256 "489502db4818501edc2ceea28ea7bd2152c54b1e83f10240b4710eb6c1e5b5d1"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-044203-cea848a/marvel-linux-amd64"
    sha256 "7a7074fafd9103d0cf59484b6990133292eb8a954336c3a4c61ebce9b2afe438"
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

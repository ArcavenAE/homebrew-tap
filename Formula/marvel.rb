class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.053104.098e011"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-053104-098e011/marvel-darwin-arm64"
    sha256 "104cc4e6dc17684bb348680a133e457f181f24574b4d9c4ff33709242165bf79"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-053104-098e011/marvel-darwin-amd64"
    sha256 "c89c1b1ed48381bfdf0096af795f9daeb65118ac4635a86e693d65d1b229b105"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-053104-098e011/marvel-linux-arm64"
    sha256 "c6359c5f897adef3824cad6fbd83dc17891392a593f211841cd9a1170006140e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-053104-098e011/marvel-linux-amd64"
    sha256 "035cdcadf37c95db6605253ef0df449e7cdfd00c36dd881e57d67731f4f2cb36"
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

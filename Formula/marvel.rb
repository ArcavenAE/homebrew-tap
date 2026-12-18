class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.040544.8654e55"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-040544-8654e55/marvel-darwin-arm64"
    sha256 "4141a9c03b860949fae4e88e4917b98a4c01faeab285e3f14aecaad5bea51625"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-040544-8654e55/marvel-darwin-amd64"
    sha256 "423175c61717501f42123a03dd647f68dafdb54e26213c6f256281fb278a5e97"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-040544-8654e55/marvel-linux-arm64"
    sha256 "8151045ada9c63e0ff8138614b5d48b6eed5b702b06e0c4c6d51ab59d279aba1"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-040544-8654e55/marvel-linux-amd64"
    sha256 "e761c42daf84ea07ebdb2df8daf146b74ae5f9b0d47755a9492f148c19b0eeb6"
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

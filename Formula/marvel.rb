class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.033933.c88b0a2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-033933-c88b0a2/marvel-darwin-arm64"
    sha256 "27e9403901fad6bd4e38683bee55411c49bb2050cc6a1c584274065459602c40"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-033933-c88b0a2/marvel-darwin-amd64"
    sha256 "a359b6767c504ea760e7b70420c1c3ee94e192f391980dced560d92423219931"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-033933-c88b0a2/marvel-linux-arm64"
    sha256 "ce6acd458f51931204c5308d0127ffb3810eb0abb343349bcc49d0391fc2a7e3"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-033933-c88b0a2/marvel-linux-amd64"
    sha256 "bb1d06c67da256fea2ec8dd70614dccb80e542b2bb2aa41eaa838c5f5113346f"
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

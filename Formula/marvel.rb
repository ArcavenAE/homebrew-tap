class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261224.040229.6add672"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-040229-6add672/marvel-darwin-arm64"
    sha256 "874a92a36cc5bfe489fb005a093e9316f7692ffd389fea0c5d47a064a1fe5830"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-040229-6add672/marvel-darwin-amd64"
    sha256 "1aadcacab2d7b616260add009c3f2436c8938d210126f4e628ac6154d70756a0"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-040229-6add672/marvel-linux-arm64"
    sha256 "7e8a47dac57231515cb9ad32093281468e0982b83421403dcfc37a821db5bcda"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-040229-6add672/marvel-linux-amd64"
    sha256 "13f73f1eb186a89c7e7ac85cc7e6254f66b27e9cfcde82f625e98cbc01eff2b5"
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

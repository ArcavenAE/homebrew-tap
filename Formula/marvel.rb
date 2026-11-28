class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261128.205723.5951f0b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-205723-5951f0b/marvel-darwin-arm64"
    sha256 "0ff63dac4995b179648c49b0b0d891295d1a7facdb1709047a9bbee6d079b5b9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-205723-5951f0b/marvel-darwin-amd64"
    sha256 "97263aef7980644a591f0bf96ec01b76c2ce56604b5d91589735a07bd521d39d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-205723-5951f0b/marvel-linux-arm64"
    sha256 "8d86d75758f532f269278e1557e5944603b24cc7f44951ffa7a971a522a4886a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-205723-5951f0b/marvel-linux-amd64"
    sha256 "b66d523b3eb9ef9c472e91d975799deae035ce425d8ec8c687ab8f504ec702b9"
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

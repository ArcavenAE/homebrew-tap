class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.122850.13e65c0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-122850-13e65c0/marvel-darwin-arm64"
    sha256 "b872a322e1943f219aea1a2512a4950518e49cd5995be7f306ade7922fd56d0f"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-122850-13e65c0/marvel-darwin-amd64"
    sha256 "8f14a4a4e50f774499fc43e9016f5444353552de83ed93585bf2366e4a723d18"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-122850-13e65c0/marvel-linux-arm64"
    sha256 "4aa300215b41c6f0d82e2c498a738d4faed8a8f98e3ca27ba9771e7e48e5fe8c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-122850-13e65c0/marvel-linux-amd64"
    sha256 "aa3590f08c2a0955e3288041f99090d90ac4f915d7fddc0a47d4fe66f4c0fc48"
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

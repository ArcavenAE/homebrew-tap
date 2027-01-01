class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.082041.80e51c9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-082041-80e51c9/marvel-darwin-arm64"
    sha256 "a104747aeb609175a4c936d83a444dfeab8be1c4ad74090d7424ddec4d3df089"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-082041-80e51c9/marvel-darwin-amd64"
    sha256 "635d70f3bc7e986cf8d0dc0237a0078608fb81742c3b4c391c14efce1658c177"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-082041-80e51c9/marvel-linux-arm64"
    sha256 "989962fd64f239583b3544106b299268f97f7573345d932eb105d2c2c071e84b"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-082041-80e51c9/marvel-linux-amd64"
    sha256 "c45ead0922c4f3f5d97a202465a91942ff3f99787b7592d01802eca848c93f81"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261221.233706.8c888ec"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-233706-8c888ec/marvel-darwin-arm64"
    sha256 "83a281555f985955b66cbe949ce9172b3ed1176beb965d4394c0c6d2a7eeaf75"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-233706-8c888ec/marvel-darwin-amd64"
    sha256 "3bf80ffadf30bef101199b25542201e1b3f97ff7ebe5920968226cc1878af390"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-233706-8c888ec/marvel-linux-arm64"
    sha256 "2065af72ebbceab4a5804b77114722d10cebbf6932072a88f1e520869cb110fe"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-233706-8c888ec/marvel-linux-amd64"
    sha256 "f2fe410581b1bcf42ceb62270b5096392694c5f8eb4a530eef3dbc95daa1222d"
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

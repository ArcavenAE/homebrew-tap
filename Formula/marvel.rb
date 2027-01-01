class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.162001.ffbcb87"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-162001-ffbcb87/marvel-darwin-arm64"
    sha256 "67ab0b149798a9013fd2565a5683cf5358d8e934cd9d23374a02cf235c2b6e27"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-162001-ffbcb87/marvel-darwin-amd64"
    sha256 "2e0f5512ef0b3d0c41120d84e50b596b220e658addb9389b2920ab95f0b8fea4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-162001-ffbcb87/marvel-linux-arm64"
    sha256 "970e214980c9214e10fbf68dc9b2b3c2a72bcbdc45ce35850e003d8df5b44f0a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-162001-ffbcb87/marvel-linux-amd64"
    sha256 "1ed77141650d773bf76731c03ba4bc8a7a91da256da3948c7507fe6553ebbd3b"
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

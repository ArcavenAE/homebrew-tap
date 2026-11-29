class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261129.075522.53f1de8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-075522-53f1de8/marvel-darwin-arm64"
    sha256 "670fa6e42e409b2aa8afec10d5dadbb43943b85bdae43f9c21e41a16163cdf7d"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-075522-53f1de8/marvel-darwin-amd64"
    sha256 "b5be5f14d041184f3d3354176c49c7e3261273c4d08765c0bd72f531eece57c6"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-075522-53f1de8/marvel-linux-arm64"
    sha256 "fa9c4f73ca0d1805669df9fd925e7415e8543b476a66886e25e4e950223d3639"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-075522-53f1de8/marvel-linux-amd64"
    sha256 "da6cfee57875455730a2cd37a69ace4454d45e262e1bf5be927f7ee6cfe3196d"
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

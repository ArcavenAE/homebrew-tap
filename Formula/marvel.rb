class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261128.213258.e0be745"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-213258-e0be745/marvel-darwin-arm64"
    sha256 "902256c79ad44d8c2ac3980cf4780bae0b7ebfd1b40b7c331947d93522853821"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-213258-e0be745/marvel-darwin-amd64"
    sha256 "caecb4ffecc43cf0cdfefa6a34a5226129c2d3d9f259c6744e5567ef190fc36d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-213258-e0be745/marvel-linux-arm64"
    sha256 "b6e3d742cc29935554c1ea5b9bd8ccb518cb7993c9f972c95c8ed8d8c7556e27"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-213258-e0be745/marvel-linux-amd64"
    sha256 "2a776b8db6b53f76005bb4bbda65f47f503febe8063024b0c8cefe29682d1e64"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.221436.9355184"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-221436-9355184/marvel-darwin-arm64"
    sha256 "117da6ad722a62b0c63872b61326533e767e17752f3fa012ca2c28b3f7e36bcf"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-221436-9355184/marvel-darwin-amd64"
    sha256 "e3b48bf2352516a1b4aeddb6dcc7d3343ba61ab618965695114234c2d2d4102e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-221436-9355184/marvel-linux-arm64"
    sha256 "632695b2ede7ee0e6acb83e2841afecad76a7b0f849b05ed0b0341d8ea3bbfe6"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-221436-9355184/marvel-linux-amd64"
    sha256 "6c5845da218dde2615f341774fee7cc75a85eda47aa271a144b9652fa25d3785"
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

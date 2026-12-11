class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.000918.d3acc65"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-000918-d3acc65/marvel-darwin-arm64"
    sha256 "7034ced28c3abf9a2bf52119ac01eb6e4e77c780c8b9f29910bc21996afe7d9e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-000918-d3acc65/marvel-darwin-amd64"
    sha256 "5903d580b8ff11ff33a9413f9677d8ca36ba60dd73a2febb374afbf33c940249"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-000918-d3acc65/marvel-linux-arm64"
    sha256 "b214350a8cfddf68c9bc4f8731a9db4fd92a2a7bebddf1d5701ed33df7b33e20"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-000918-d3acc65/marvel-linux-amd64"
    sha256 "0da52b3f065eae298401a6c9f6e66a3c845945f844e6b3b5cbea0c68f9893ccc"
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

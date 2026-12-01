class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.220636.a3bb9b8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-220636-a3bb9b8/marvel-darwin-arm64"
    sha256 "0a9a3ce720b2dd2d54d527df2c15fc406191187aaec1563d157d2f27f1acd110"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-220636-a3bb9b8/marvel-darwin-amd64"
    sha256 "2c3f8342d3ae7e04a20a3523eedf6ac2a7ada4db7f44d14ab4fdb5fa216a76e8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-220636-a3bb9b8/marvel-linux-arm64"
    sha256 "129013f3945b50afab1c68b4ff89cc34233521babde6fb7c257d253174b7c3f5"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-220636-a3bb9b8/marvel-linux-amd64"
    sha256 "32a173ae545062c41f4a78ac5e8006e6603be7e506999c45a8dfb402ee3437f2"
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

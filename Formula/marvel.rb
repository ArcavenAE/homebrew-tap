class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.021123.18ce220"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-021123-18ce220/marvel-darwin-arm64"
    sha256 "77f70bbb1babc5a35dcb92c4f13c4209436e70340a84fd40956d7386ed3ad6ac"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-021123-18ce220/marvel-darwin-amd64"
    sha256 "804a2ae17ccf098f2869be05a63aa4b41bdc2c212e5a0e2215842fed97fb42fd"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-021123-18ce220/marvel-linux-arm64"
    sha256 "81048e71144f78b8854d14dc62e597eee0fc3cdf6201c5140efb84932cdffd27"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-021123-18ce220/marvel-linux-amd64"
    sha256 "787db47aeac9a021770a3dd84ce01fa7847b94cc120ef6ad918b2349c98f5dc5"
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

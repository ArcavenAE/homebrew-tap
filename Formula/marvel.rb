class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261129.064030.0c2c17f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-064030-0c2c17f/marvel-darwin-arm64"
    sha256 "84e191dc9ca2185cc9d2e84cd6aa44e8cb39a66e00d40a64500070ac98f855e4"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-064030-0c2c17f/marvel-darwin-amd64"
    sha256 "45337fbd5d40c131fbadf5fc5959151b9c24fbd61a9eaf696eab06f01bd2b232"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-064030-0c2c17f/marvel-linux-arm64"
    sha256 "8ce43e113bff97abba641b7f8fcc248cfddfa97bfbffe78f35128cc5b7d25d2a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-064030-0c2c17f/marvel-linux-amd64"
    sha256 "ab78bb2d9972cc4408526627b92ba3552c2d9a62774aa6c03c8229e15682c64c"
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

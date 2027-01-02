class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.020240.78d7a4f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-020240-78d7a4f/marvel-darwin-arm64"
    sha256 "d06ea51d93eca3cc14c191056b3a6b083e40e6d2c1cabbabac8dff991edf0997"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-020240-78d7a4f/marvel-darwin-amd64"
    sha256 "096c0b880b207137b870123fe2384217c7d05e2453319de3d45a6182fc6f25ed"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-020240-78d7a4f/marvel-linux-arm64"
    sha256 "2adb108afd48d4d08e95ee219b9f8ef558d7e15adf460733dc2c8e7e7305b8e0"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-020240-78d7a4f/marvel-linux-amd64"
    sha256 "c83cdcf1a60fdbb58cf854a692664f43831944a7a709fd134529b22df0798fa4"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.001810.3284db1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-001810-3284db1/marvel-darwin-arm64"
    sha256 "73f50a4803a113aa06624e4cc192b4195d6d8242fee3e841e4959db599533e04"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-001810-3284db1/marvel-darwin-amd64"
    sha256 "8ffeacf3b50f3870995b0391538bfe0bd2c0fdb8f716d39bbde78c4985644d4e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-001810-3284db1/marvel-linux-arm64"
    sha256 "ce7f31e649654fd2b8910057cf2d95ee1343f7d1c3bcf2ad43d077ca9f61bde5"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-001810-3284db1/marvel-linux-amd64"
    sha256 "7908255df930a7834a418246aa0595a375910b6e03cb21f324c5b400792ef168"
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

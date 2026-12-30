class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.094703.842c2ce"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-094703-842c2ce/marvel-darwin-arm64"
    sha256 "2f6dda2e7de2784d69f8510e8bdee5b6b5ef5543f88bd81e666ad0ca9ddcf67d"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-094703-842c2ce/marvel-darwin-amd64"
    sha256 "892fb0ba0bc1b151394bab050483b4347bcb39000188e744d7cfdc56e738c1ac"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-094703-842c2ce/marvel-linux-arm64"
    sha256 "acead072be35f9341c6df064e426fb5c80de14d1f70f74ce0dd60a2f89bdce5d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-094703-842c2ce/marvel-linux-amd64"
    sha256 "07f8da74bca07ae0996265ba30235c5d3e1090f36689f98298b3cf099f5d2c68"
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

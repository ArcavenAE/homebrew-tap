class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261219.041133.8d6054d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-041133-8d6054d/marvel-darwin-arm64"
    sha256 "348a821c32feefc2810d4b1f9e35924aa9a0814853ede6f694f3cb3fbfeacaf3"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-041133-8d6054d/marvel-darwin-amd64"
    sha256 "e252bf1a7c9203a13517470109a3d24a6a473d009fa225e9a382e18a96e1d605"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-041133-8d6054d/marvel-linux-arm64"
    sha256 "d7d575051a42d6e9a7286907bc511b7f52131fd11a3682cc0d015871a9e675e0"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-041133-8d6054d/marvel-linux-amd64"
    sha256 "16372e896b32b9c373fdcc345d82a4228fe7edec9b18a1badbb34ae33478a25d"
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

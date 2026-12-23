class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.121404.e7564a2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-121404-e7564a2/marvel-darwin-arm64"
    sha256 "ba498ff9b40d71e989814f03eaead7224b1ba8ee5fd9e1612155c5761289def6"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-121404-e7564a2/marvel-darwin-amd64"
    sha256 "4634eb0077074c96257ef5e45924b18b5252ee17d4e84b077b9cc0eb8c53d9b0"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-121404-e7564a2/marvel-linux-arm64"
    sha256 "d6e8bebc9ab4798b688598aeb2082bb1d3171acfbe695a44021b0aa2d1278243"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-121404-e7564a2/marvel-linux-amd64"
    sha256 "93b00aa7d9309214fce29fed4e67762c2564052293e6613e1b4e9fd84b6a1550"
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

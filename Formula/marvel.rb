class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261215.165854.0593380"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261215-165854-0593380/marvel-darwin-arm64"
    sha256 "862d93f58a41a1289acb8d3162e4c99d6170c82fed9856d3e4777decd7558c15"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261215-165854-0593380/marvel-darwin-amd64"
    sha256 "4fa9447330c93e33e738190adeddd761f69c6ed00112e811b640a712eca4696f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261215-165854-0593380/marvel-linux-arm64"
    sha256 "0d0fdc0eb7a6e810fb7a337b1ffaf4fbbe0451925dbca5de4722b9764d6b7333"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261215-165854-0593380/marvel-linux-amd64"
    sha256 "75d808d275aa07d6a342627e4df0cb820c5380fe8b853734aa561b4645fb70b7"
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

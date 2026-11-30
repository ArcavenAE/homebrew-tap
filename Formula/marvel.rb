class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261130.070951.32cabbb"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-070951-32cabbb/marvel-darwin-arm64"
    sha256 "dcdd26292e6c001050f2c8c91c8f6c42500d18a0dbb72e6a37e58d4749d08e87"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-070951-32cabbb/marvel-darwin-amd64"
    sha256 "7e37023bc5dd59c4cf769fc982add0a03c744c7f0a38449d6f7a181813701833"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-070951-32cabbb/marvel-linux-arm64"
    sha256 "aa860556819f8ee24587f80d6e7de644a9b282f6a149084aa02469a176e1646e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-070951-32cabbb/marvel-linux-amd64"
    sha256 "d8768c9a37bb5cd2a0ca6b065530b8a3f3ab21f14620e41ab15b43a1e5c890b0"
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

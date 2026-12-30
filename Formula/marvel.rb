class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.102758.484eaa8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-102758-484eaa8/marvel-darwin-arm64"
    sha256 "50a5597c10ec0d7d10de777e9e7663f850c133f005923fb096dcde4f751605c7"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-102758-484eaa8/marvel-darwin-amd64"
    sha256 "08e2801dd043fc0a1d3e17a991f932d5971cc7b94590e73cc529ff330cbaf842"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-102758-484eaa8/marvel-linux-arm64"
    sha256 "cab3eebe3ba1c6062878a3df0668aae10d3e3d32b8cb816e894fe54bf8fe7e83"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-102758-484eaa8/marvel-linux-amd64"
    sha256 "033a2b7a21a0ec1dfe94c9d11053facc5d871044b0107d6ecc9967b5d627e0a9"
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

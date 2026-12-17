class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.185207.9bcd3a8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-185207-9bcd3a8/marvel-darwin-arm64"
    sha256 "67283b07778fd43e4f9e23e9d076f100e8500a1c0c87016e081a0e84001e8641"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-185207-9bcd3a8/marvel-darwin-amd64"
    sha256 "f15c2fa6753f320d9436de4de04e9e17c691603ce2910e32fab283ab4fbbcb65"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-185207-9bcd3a8/marvel-linux-arm64"
    sha256 "2851839dfd1b76be68fe298e0f8712a06a284a3eb5f36a738f2a4031c5de3bce"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-185207-9bcd3a8/marvel-linux-amd64"
    sha256 "78f2e5d9820e711ba1d9d1f9c8feab5970e0d564068138e3228e86223f2cf449"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261216.214203.ac1ef38"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-214203-ac1ef38/marvel-darwin-arm64"
    sha256 "c19f3424a27c50657dfce8688636a955ac3783f47389a0e8efe3e2c35bb7e4b9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-214203-ac1ef38/marvel-darwin-amd64"
    sha256 "17180b4a95d48e0c0a47915844c2b73aef930b68dc7d1b32764f910f5e667f89"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-214203-ac1ef38/marvel-linux-arm64"
    sha256 "9432515ffb1ee5d364ffde425a55a83c0be87faf635cb37623425b3f370626e1"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-214203-ac1ef38/marvel-linux-amd64"
    sha256 "13f059335e92f1e5aa17118666b5d0ed9417bf90cffc3b5c6067b0b5d14d8bda"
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

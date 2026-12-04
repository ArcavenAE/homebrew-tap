class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261204.120459.33ecef3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-120459-33ecef3/marvel-darwin-arm64"
    sha256 "3734804ef9b74afa30f3410176609e1a62291e70da4f2456adcbb69e4a419b53"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-120459-33ecef3/marvel-darwin-amd64"
    sha256 "ad91e993c6881bc0327b0d309f3820add2e1c6d32133ce85205f8d8cd989660a"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-120459-33ecef3/marvel-linux-arm64"
    sha256 "b074d9b5c9eea7178a0b04844eed6dbaf6ec255fcc03552bcde2fc5b2b945925"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-120459-33ecef3/marvel-linux-amd64"
    sha256 "1e3324584da48fbb6453832779b8025084f568053b712efa4514241e0eeb46f9"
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

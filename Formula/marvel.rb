class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.052413.76b1de3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-052413-76b1de3/marvel-darwin-arm64"
    sha256 "ee9475a1c1ecbe0e127cb7c33b1a4b8e270d2977650e8d6bb9024167beae54eb"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-052413-76b1de3/marvel-darwin-amd64"
    sha256 "b2a1e3def8fd1c77d66cfe3a9e3c4cca7a709b7bf3b960255256728d6fbcf1e3"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-052413-76b1de3/marvel-linux-arm64"
    sha256 "31e38c319a350301106f057ee24a482e675b1857a46d1312b0605f142480570c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-052413-76b1de3/marvel-linux-amd64"
    sha256 "7256f9cb8b47d53a38d5a0e1e72a8d3943fb0c1c18b6908258c966a138ad78dc"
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

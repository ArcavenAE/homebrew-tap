class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.170654.0f6649b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-170654-0f6649b/marvel-darwin-arm64"
    sha256 "7adc0a96eac716b507103adf92f98780be2036e3a235e065107b1bb80bfa127c"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-170654-0f6649b/marvel-darwin-amd64"
    sha256 "1c5913631d617a31af62a509fee4286c7ffb522d9427f9aa62ebe78f6561f55d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-170654-0f6649b/marvel-linux-arm64"
    sha256 "ebb41dc4e72254d74fa4b020ec8f98dc8295603d014d3eda8d3e2420dce64c1a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-170654-0f6649b/marvel-linux-amd64"
    sha256 "6d563ad797c499f9f9962b4e459e969d85eed9c48e5d79bb1ac9c502ad51d37f"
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

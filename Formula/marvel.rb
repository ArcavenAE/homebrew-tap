class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.214906.9a561f8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-214906-9a561f8/marvel-darwin-arm64"
    sha256 "0e87760f803aa7422e9a463abd246da651f375e424c9cc515528745e4c542ff3"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-214906-9a561f8/marvel-darwin-amd64"
    sha256 "48c824aedc84a47b7b09ff5533be5fe3a235f55f4cf72480b2b508974e26dc0b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-214906-9a561f8/marvel-linux-arm64"
    sha256 "8eac3020da38371feef00de5350e03957212c58a6e2ff8f74fa051564dd3a2ec"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-214906-9a561f8/marvel-linux-amd64"
    sha256 "d7bae609280e5e3b0ff8e581a6acf101c9d6fd1dc607cc2310b639174090758e"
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

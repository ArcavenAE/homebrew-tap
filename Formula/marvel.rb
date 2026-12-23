class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.165329.01368a8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-165329-01368a8/marvel-darwin-arm64"
    sha256 "1bbc6d8f522a3b584da8bee9c52a06f27c3cc09c98e25b173646fd124c09286d"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-165329-01368a8/marvel-darwin-amd64"
    sha256 "ab86c16b78a6dc8d73201cc9a9fd64020e477257e40042656c545ed67a6f5fef"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-165329-01368a8/marvel-linux-arm64"
    sha256 "1aa8fe15c4319e0e29b5775fa765da2ec48c5ab3dbef7d84b0d8c1da078c78b9"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-165329-01368a8/marvel-linux-amd64"
    sha256 "94efe01517e4486b284fdafb0e330e3ea3c51d93af8012d2cac442b51b5405f0"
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

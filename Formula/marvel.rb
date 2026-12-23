class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.090417.8536f2d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-090417-8536f2d/marvel-darwin-arm64"
    sha256 "44849bcd72a591695198f4474afee9df233d87c481b89dbaa25bcddad41cecc2"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-090417-8536f2d/marvel-darwin-amd64"
    sha256 "5e92fab171fe9d741a42a5cc35f1265ae6ba22ea3fe93a0e839dab82e4dc00f4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-090417-8536f2d/marvel-linux-arm64"
    sha256 "b1c080e14c726d9b26c622ef067e84b418941903b8479b73e9500b675d27a34d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-090417-8536f2d/marvel-linux-amd64"
    sha256 "62b92ac6cde3852d6048b5830e0e9a657c0baae3e81669c185da634d2fcf17d7"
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

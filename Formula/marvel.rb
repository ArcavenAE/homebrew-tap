class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.071149.e29c0d0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-071149-e29c0d0/marvel-darwin-arm64"
    sha256 "afd37a6ea3eb5186867afa5d5f421d07199f448803b86f11670dbf99aedb6297"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-071149-e29c0d0/marvel-darwin-amd64"
    sha256 "ed92f5d2f797a98e1b2d800d59221c369c8a670824352df827cb5636f66cdec0"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-071149-e29c0d0/marvel-linux-arm64"
    sha256 "aea82462b585d4445e13eaeac1733e91671e3dad71e1e1f85472f98ffdf42706"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-071149-e29c0d0/marvel-linux-amd64"
    sha256 "7b0aa1493e63e366cf50d979b142f72ab57be7614e29b9d9a1703dd5ec3e3ca8"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261210.222858.ad682aa"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-222858-ad682aa/marvel-darwin-arm64"
    sha256 "1e72a8d0b22ab38459627d80edeede20d0873e31ada9204d3a5e40a25ca6a0f7"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-222858-ad682aa/marvel-darwin-amd64"
    sha256 "f224252cf45761213b26fa7603c7d2dfe91cae418adf96a0f48c051b68cd5e2b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-222858-ad682aa/marvel-linux-arm64"
    sha256 "7441673805b023cd2d6b1dc2201ee94ea942c3aa6e043b4aa5d487fe3296df8c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-222858-ad682aa/marvel-linux-amd64"
    sha256 "59eca261f96130fd52a594c485eb1056d1d77bbb1425516a9098ee73e0a2d373"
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

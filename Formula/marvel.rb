class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261221.163909.dedc3cf"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-163909-dedc3cf/marvel-darwin-arm64"
    sha256 "8ea603ef7c42bb3e5c34058266b71b8152840b9f42f157ab48266b700386d872"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-163909-dedc3cf/marvel-darwin-amd64"
    sha256 "cc2b183a67eb4a1a8e1f67f34d09fec035675b657bad2f938490ca326ca54002"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-163909-dedc3cf/marvel-linux-arm64"
    sha256 "8666cb2db59f123be388f0d0fe479adfdac540873e8b368712fa0c4244aa10c4"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-163909-dedc3cf/marvel-linux-amd64"
    sha256 "5e198404bb9df4ed73935e32a1bf3f3b5e2de271f0cf5ab277c0c806c2d59d2d"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.010321.10c323b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-010321-10c323b/marvel-darwin-arm64"
    sha256 "8a0ac122448ba2640f188f1d7f4049eadcecd0a2a3980ccc3414a345ca8bf3ef"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-010321-10c323b/marvel-darwin-amd64"
    sha256 "f735b29002b69769e0223daf543aa4806676cc4713adefa00fdfb379fdc0e810"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-010321-10c323b/marvel-linux-arm64"
    sha256 "31a6d472fe163cc19db3b27f3c9281e15c700181008bddb132677049835f406f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-010321-10c323b/marvel-linux-amd64"
    sha256 "bec40211e2c43517ed80901a1dabace1b807119eb8957a5e6ee42ac403cef7fa"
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

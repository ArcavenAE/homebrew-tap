class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261210.202748.7fa8de1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-202748-7fa8de1/marvel-darwin-arm64"
    sha256 "677163b127f2f2a2ca2e351195ad25cfc6f0c20f4db6c6fc9b29ebc129d1a5af"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-202748-7fa8de1/marvel-darwin-amd64"
    sha256 "c09ac3e667094838e9cb29392e1f20817c10813fe62a6c79b8bc547bf9016420"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-202748-7fa8de1/marvel-linux-arm64"
    sha256 "c146df410951882bc3cfe39f412aaa06cda4b2c471ecbc6e41760e0884fdfc48"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-202748-7fa8de1/marvel-linux-amd64"
    sha256 "c0b7f8c712eda3c99b53a8db94a65662a8ec3784079f8db1f917a37ff9e9245e"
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

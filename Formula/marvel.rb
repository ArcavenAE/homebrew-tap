class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.021315.09e7ce9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-021315-09e7ce9/marvel-darwin-arm64"
    sha256 "7d1c6a4670b6f19a1c6959b92e117b362e70bd2c521a58cef1e848f42c44b15e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-021315-09e7ce9/marvel-darwin-amd64"
    sha256 "a18f80a8476f94189b2ce83b81f78646607aff3a4f04dedca65b092d75ed2ab4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-021315-09e7ce9/marvel-linux-arm64"
    sha256 "8995a33cb9da3e96033a1405655c82e398675e3b2a2cb59490a5cee05f1505de"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-021315-09e7ce9/marvel-linux-amd64"
    sha256 "b6cba458d658168eed8dfc730b683d91b12db7b1715ab3e7b70b381d4868c1c5"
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

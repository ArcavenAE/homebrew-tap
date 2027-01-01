class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.195608.a9fbb8b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-195608-a9fbb8b/marvel-darwin-arm64"
    sha256 "4bdc66b86d79b6239339f6430e56663e8ff432e206ce2b3958eef8cb004af69e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-195608-a9fbb8b/marvel-darwin-amd64"
    sha256 "c0b74ec92aa84e88105b908311347cff6005f57781968b5e9cf1771bcb917798"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-195608-a9fbb8b/marvel-linux-arm64"
    sha256 "27e2ef5c963d3d6ffb4d1a06a602d5ef188a3ebcc379e8befb76a4b3848d4d4b"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-195608-a9fbb8b/marvel-linux-amd64"
    sha256 "721ed1761da025785d2fe2f0d3bf0bb5d9f44f689140def434b612047c19189e"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.182231.a873614"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-182231-a873614/marvel-darwin-arm64"
    sha256 "7fb1444623e18e93124ab5a77d5f696a97c94f27292e5826515e95ae3f6442fd"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-182231-a873614/marvel-darwin-amd64"
    sha256 "e03e64e4c8b8e18171bd3f3369666b34d60174472ace569da1a627a3457794ec"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-182231-a873614/marvel-linux-arm64"
    sha256 "76a0759c8fef58d6f16e1c324468e9ea158a99f3205f8c4fee48388186d12612"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-182231-a873614/marvel-linux-amd64"
    sha256 "095f96f82f2dd8d31371a063327977a127785dcbca441f2b8b67bc2d9cf490c3"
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

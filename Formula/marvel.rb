class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.182447.60fee71"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-182447-60fee71/marvel-darwin-arm64"
    sha256 "5fbaffca25ad563e62aae91f0512a8bc0401d78a9e4b91ff34f912de29ebadc9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-182447-60fee71/marvel-darwin-amd64"
    sha256 "799d2a1ed28fbe033ce4191e9977fb19ec7131ad37aeccaace1da89d80b5d1e5"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-182447-60fee71/marvel-linux-arm64"
    sha256 "74dde11bd8d5b3bc05069a5fa3c9631c9e2d29383ee17e52109dc1034a534046"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-182447-60fee71/marvel-linux-amd64"
    sha256 "7cd36cbb6abc18a16629febc76f91fdcaf1d88bd1e6f4ebc3e048e852d84245c"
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

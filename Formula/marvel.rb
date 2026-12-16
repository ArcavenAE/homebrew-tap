class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261216.225735.40254e1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-225735-40254e1/marvel-darwin-arm64"
    sha256 "c48a42eeb28880c6ac0f1a408b0b1426319f240adac70669a723d42206cb7c52"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-225735-40254e1/marvel-darwin-amd64"
    sha256 "0369588a0cb3564aaa1f8cf2bdfa46d5092c66b412383215e298dbaad5f7edad"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-225735-40254e1/marvel-linux-arm64"
    sha256 "09bbf428f0432e703cbd135b80ae7186f058183e2eb9a849a55d78a21b8a531d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-225735-40254e1/marvel-linux-amd64"
    sha256 "bc94841bca0b6d6ddc373f3b047f59b9d50d9ff733b9c121938e42641622fbce"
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

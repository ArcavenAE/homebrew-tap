class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261221.190107.540e9c9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-190107-540e9c9/marvel-darwin-arm64"
    sha256 "83bb7b83ee5d1f30a02a03a3002da092465c2f0b15a307efd0e342178a6063cf"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-190107-540e9c9/marvel-darwin-amd64"
    sha256 "4d902aa2c26ceb6d9eed1fec68c8416c03e8bc8c7f28f7f5a857b5b0fba1c3c2"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-190107-540e9c9/marvel-linux-arm64"
    sha256 "d10c915b642acd2b97d1cbe09fe82d51416a9e66538f5de4a5afdc9db6e2f816"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-190107-540e9c9/marvel-linux-amd64"
    sha256 "9b9eacb69b5dcc170506099148d7e9980e8b56816d1a0b30f9c94e6f3e7cf99c"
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

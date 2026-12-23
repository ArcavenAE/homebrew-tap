class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.024641.5793034"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-024641-5793034/marvel-darwin-arm64"
    sha256 "86f08c7ec7fc737bf5a85816a9980e07875a324edfd051934c22062b71224a12"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-024641-5793034/marvel-darwin-amd64"
    sha256 "18b456d01810357227ad60e53aad40e5633c23d78f7037396cb55ff97ed6f9ec"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-024641-5793034/marvel-linux-arm64"
    sha256 "0c0365d322fb495f141a9d36e1dde628dfa48f087ad2dc3dad0ece853efb1eb9"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-024641-5793034/marvel-linux-amd64"
    sha256 "8b54b84c85417f507ad222134900de2f71958d084e4c6a2a61bf1221b44913b8"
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

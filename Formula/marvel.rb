class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.161623.c19e1f5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-161623-c19e1f5/marvel-darwin-arm64"
    sha256 "08d11e94a2c80d2c024d4849af2b1682f571a57d2c124803c79121c311ca408b"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-161623-c19e1f5/marvel-darwin-amd64"
    sha256 "8f0f5318314cecda25521f59a2dda761aaccec26594e8b202d37d52eea41bf93"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-161623-c19e1f5/marvel-linux-arm64"
    sha256 "9cbb9ca88bf605d8cbeca9f525bf99f6311e95a167584920dc87c79abcdae915"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-161623-c19e1f5/marvel-linux-amd64"
    sha256 "b363712e47893ba5e0ec47479158cddf6a2ff9506a1882702f1d01ba6797532e"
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

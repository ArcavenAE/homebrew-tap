class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.103409.5a5d3ef"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-103409-5a5d3ef/marvel-darwin-arm64"
    sha256 "59d8bd27e303cc95bae282272de00d8ade7507801468d3e9add0c410a1420bad"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-103409-5a5d3ef/marvel-darwin-amd64"
    sha256 "6431ee95832beeb8bb527a6ecfddff012ad8c7b97dabf9a56772b88566879659"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-103409-5a5d3ef/marvel-linux-arm64"
    sha256 "e1640c93a025026e6ee1d97ee07f486cadfc6652a78aa109f42577f15cf2b2be"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-103409-5a5d3ef/marvel-linux-amd64"
    sha256 "31d68fd0a409429e9fa050dd8a97e36f4c9f5b0e95d9773b61eaada3161ce092"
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

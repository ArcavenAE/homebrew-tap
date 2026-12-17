class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.224018.dd45257"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-224018-dd45257/marvel-darwin-arm64"
    sha256 "351b9deb329348ece34473f81e63dabb7c46905883c9869f722ed263ebdfbb47"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-224018-dd45257/marvel-darwin-amd64"
    sha256 "17e53b6d2e2d6526d6d2bd5ab1e86b17465efbace4ea27903a7590ce10f68ef5"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-224018-dd45257/marvel-linux-arm64"
    sha256 "cdc8eda4bf0b2e2b126596dd4686ea5a71549aac17e41938be49d4e6dffd4b8e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-224018-dd45257/marvel-linux-amd64"
    sha256 "1386484160b8b3237771de4c1258c6a14c2051b1a0a45161f02eee8f01a5bd44"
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

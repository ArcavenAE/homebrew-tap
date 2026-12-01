class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.045804.5fd3e5f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-045804-5fd3e5f/marvel-darwin-arm64"
    sha256 "5e2fc6961415ad34c5d591cae95bb6102c26eab3b07639c4da26e7e5ca6c80b3"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-045804-5fd3e5f/marvel-darwin-amd64"
    sha256 "2cadd122c8ee8059c29269dec524d1ddda26348f48332b2f1b582a4fc7895807"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-045804-5fd3e5f/marvel-linux-arm64"
    sha256 "ce5c81d5d1f1a1fc4b0e65316a7b87a7d7a10cc9babfee52931b1958de7d717f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-045804-5fd3e5f/marvel-linux-amd64"
    sha256 "b8054c602f93e4f9a7671d619b088c86565c0bd8085b94df3912bee756a945d8"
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

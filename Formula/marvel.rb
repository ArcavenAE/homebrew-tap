class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261129.203256.5bf9077"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-203256-5bf9077/marvel-darwin-arm64"
    sha256 "ede56166ab6545a37c79dd6c8efa03824128c779d8dfe9c02d4bbf7601847912"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-203256-5bf9077/marvel-darwin-amd64"
    sha256 "294803c5ac220f7099f3b9e7d7fe8f976b18d3bb85031ee199dc7780ba3d7bcd"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-203256-5bf9077/marvel-linux-arm64"
    sha256 "ea177ff15ee853797abd375e8ef94bf2b128fcd529b86f509c36b5c3672220bc"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-203256-5bf9077/marvel-linux-amd64"
    sha256 "a518d40bcc3d7720797d0803571a895c676b795a206c4ca94f3521b240de8c82"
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

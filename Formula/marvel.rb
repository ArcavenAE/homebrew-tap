class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261202.193712.b892748"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-193712-b892748/marvel-darwin-arm64"
    sha256 "3b5af8148d8db27a34fbad809b0aa4303dd9c55047249a23de04c98744501da9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-193712-b892748/marvel-darwin-amd64"
    sha256 "e8f5df5a150b03286125db1cdb4c1e34b0be018c4821da5f3bee11a7f779bf97"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-193712-b892748/marvel-linux-arm64"
    sha256 "13bfb057275f5caa78e01b13048ec5c7e143dd98e9c1900c4113fdd41ca9c76a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-193712-b892748/marvel-linux-amd64"
    sha256 "4fdff9f59ca2c7ed7e9b4a47547266aa40cdfc4cee93989d7a2546bf04b0e643"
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

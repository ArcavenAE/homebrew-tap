class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261204.090021.01baff4"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-090021-01baff4/marvel-darwin-arm64"
    sha256 "03f63b31cde15308dc19a247088b4876db80e31596036fa0b637d1b725d5e776"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-090021-01baff4/marvel-darwin-amd64"
    sha256 "e1e6eace3acd5d9f2bc3f76ba6e1dd0fde42b8636bed411e7cbc4a332ef4c861"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-090021-01baff4/marvel-linux-arm64"
    sha256 "16a6b2f1454c998a2553bca9969da398ca4791c30847de875847138718b8f70c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-090021-01baff4/marvel-linux-amd64"
    sha256 "d93a624acc5779a467eaa0a561152605fa89424989a1bc771096c5665d49a1d7"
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

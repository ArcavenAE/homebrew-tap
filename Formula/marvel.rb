class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261221.121334.6d56515"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-121334-6d56515/marvel-darwin-arm64"
    sha256 "980fd06a8d410bdfc1dcd32e08ada782ad38563b9abcefc3c0acd5c076c66402"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-121334-6d56515/marvel-darwin-amd64"
    sha256 "b6cd61bf8b1e050e28327a3cfbaeccb929cfc540379971eb27829ec9c9ec4b63"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-121334-6d56515/marvel-linux-arm64"
    sha256 "a41c369333c230035dfc4c0e21355ecbe4605fd256a00784cc85bfb743c1f3c3"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-121334-6d56515/marvel-linux-amd64"
    sha256 "4c3cfa98053352167788159166dc5be21e93969d6e81409be5dceb243b91957c"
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

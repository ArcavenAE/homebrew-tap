class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.063424.a2c45cc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-063424-a2c45cc/marvel-darwin-arm64"
    sha256 "bcb4dc6938a82de1a6cbe8e2c4d0632e7cf180828da83d01933869fe8d5ca950"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-063424-a2c45cc/marvel-darwin-amd64"
    sha256 "c81906a288ab2478824f2828ff9d8db9f7050668f7ace97b3ed4f436f2041348"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-063424-a2c45cc/marvel-linux-arm64"
    sha256 "b49422c0b9495e7b1adc3989a7d1471d643081aea4979fa187209c3aa8c76129"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-063424-a2c45cc/marvel-linux-amd64"
    sha256 "5c698c546a2e224683833db0c7945706b0e9671fcf63106f67b6778b87979f23"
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

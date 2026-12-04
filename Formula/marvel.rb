class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261204.053102.bf128b0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-053102-bf128b0/marvel-darwin-arm64"
    sha256 "93ae124a22144903eeab25463cfb29b3f0d43a847005e3580a04d7f1a00f570a"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-053102-bf128b0/marvel-darwin-amd64"
    sha256 "ce09fc41d1315472fa4049d447e1fd09bd81e79578b3a9031bb0d795b946efa9"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-053102-bf128b0/marvel-linux-arm64"
    sha256 "60fb0ecd97e9485cab12b41e46d2c186dc99bb0a02b86939a6e8a6c3e7d5a4b5"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-053102-bf128b0/marvel-linux-amd64"
    sha256 "e08e9dc9cee83647efac2939c352cc36f4684201091440b9bc2ccbdf4d755570"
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

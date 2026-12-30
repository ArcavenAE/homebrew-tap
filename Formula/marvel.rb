class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.223511.9ee616a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-223511-9ee616a/marvel-darwin-arm64"
    sha256 "9cd9d4682120455ed85ccb8694eda6a9301596d683a1d9a05036fa51d05ed045"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-223511-9ee616a/marvel-darwin-amd64"
    sha256 "05c46f2c75d41427f342f28e37c8f6a836820645b1ebd796362af914c059c162"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-223511-9ee616a/marvel-linux-arm64"
    sha256 "dfef4fcdcaabd1a9114c964b1e0b220347634d14557242bcd47f2207f79529ee"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-223511-9ee616a/marvel-linux-amd64"
    sha256 "e439d3f2e681b247f2481e1fd75e941c3c22289538e9b3434d184bcdc8f8536f"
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

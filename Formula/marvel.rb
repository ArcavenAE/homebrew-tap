class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.202821.1989ce4"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-202821-1989ce4/marvel-darwin-arm64"
    sha256 "33d80755ac1e572cabbfdc3369db582ffef9308e2c0111bd646e858d7a8503dd"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-202821-1989ce4/marvel-darwin-amd64"
    sha256 "6a3569d0e6f8e17b7b93d1254b8cdf380f9abed82776d14f06a908de8efd43aa"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-202821-1989ce4/marvel-linux-arm64"
    sha256 "2564f986d03244acb6c87f6fdc011dd16c779bed9d7464b25e714cf94504699c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-202821-1989ce4/marvel-linux-amd64"
    sha256 "9ba4dea2ff1b88377d05f24eeca88d48517a5b7ace251a424f0da259b74fd7ee"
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

class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20270101.174101.9c0bcd4"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-174101-9c0bcd4/sideshow-darwin-arm64"
    sha256 "5d1fadef64d4446227fcbdec82bc667bebb4128dd68951af8b8cab496d9ee56c"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-174101-9c0bcd4/sideshow-darwin-amd64"
    sha256 "576a8b2fc214d9e8be497631f9d3cda1f3e5a3cbc1248e195a4f4604f42fca2b"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-174101-9c0bcd4/sideshow-linux-amd64"
    sha256 "9f19b397f186b707e74a2ea024c6fec4099204c6f3b5ca1bb0c2a5bc862819aa"
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "sideshow-darwin-arm64" => "sideshow"
    elsif OS.mac?
      bin.install "sideshow-darwin-amd64" => "sideshow"
    elsif OS.linux?
      bin.install "sideshow-linux-amd64" => "sideshow"
    end
  end

  test do
    assert_match "sideshow", shell_output("#{bin}/sideshow version 2>&1")
  end
end

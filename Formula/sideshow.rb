class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20261230.184046.9183462"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-184046-9183462/sideshow-darwin-arm64"
    sha256 "851a7ce837b04ed0fc4a5df6d679c92db8c23154bb0a63a941fc39059c816df2"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-184046-9183462/sideshow-darwin-amd64"
    sha256 "19dd47675de9ca57a7d2b3f8f7b8538e483d735faaafd6ccf82cd63a419a0f82"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-184046-9183462/sideshow-linux-amd64"
    sha256 "6c837a3f68946639e6f3edf91338f6073abeb05c0ee559020a2710c35cc19e02"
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

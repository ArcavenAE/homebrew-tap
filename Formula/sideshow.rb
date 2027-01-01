class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20270101.185731.285b313"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-185731-285b313/sideshow-darwin-arm64"
    sha256 "abe05cae3da4ff0edc0b1132f0e70c46280487a813ffce53853b724ee42b887b"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-185731-285b313/sideshow-darwin-amd64"
    sha256 "f05d915a3255b978703078146b7dd11a6714be4b4963a5c47f259ee2305ceb9f"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-185731-285b313/sideshow-linux-amd64"
    sha256 "d4bdfd79df11a4ccb1aa73215b195c0270e74efdfff591761bbf9ddc539beaf2"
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

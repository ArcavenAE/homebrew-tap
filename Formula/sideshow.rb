class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20270101.210428.b5c0aa5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-210428-b5c0aa5/sideshow-darwin-arm64"
    sha256 "7108c6f4d983e31184561c626aeb6e026c127c10b84cd94996cb35828c5c0cac"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-210428-b5c0aa5/sideshow-darwin-amd64"
    sha256 "514ca5b481255bbd085bd77922d30f0b24f68186b7ef9a4f3189f4a0869edeff"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-210428-b5c0aa5/sideshow-linux-amd64"
    sha256 "eecb8c3f8b791f112dc7f624226fb2125ab64505d8c58a5df0ac8a7d2d86e707"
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

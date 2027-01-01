class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20270101.073740.b512eb1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-073740-b512eb1/sideshow-darwin-arm64"
    sha256 "255f97b8d9cc205884c28b3f90d034214a997d34e1acb75702d7e3e1c6d5ec49"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-073740-b512eb1/sideshow-darwin-amd64"
    sha256 "8b577d7ac240ffc12814c5173878689e1e24151e120a7cec04887737aee9f85e"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-073740-b512eb1/sideshow-linux-amd64"
    sha256 "44abaada7004a15d9ec06bb866e931c9089c1fadcf622644a5c4f9875a5b0bf9"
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

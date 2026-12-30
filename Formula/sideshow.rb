class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20261230.104434.38bd961"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-104434-38bd961/sideshow-darwin-arm64"
    sha256 "af51bb6f22228d193bfed7548a9bfebf289fb4323e9a84fd33b34085c86c7d04"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-104434-38bd961/sideshow-darwin-amd64"
    sha256 "ef6617b8436d2a0186d0563c0c71accd8290c75bcdacbbc8ca9072d7362d0cca"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-104434-38bd961/sideshow-linux-amd64"
    sha256 "7a3c0c99a0bcdb6a6250fbdd220fa883ee36ffdb20934c15bb3ae76d539a6a0b"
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

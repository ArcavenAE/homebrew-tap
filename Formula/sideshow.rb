class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20261230.164828.e0309a8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-164828-e0309a8/sideshow-darwin-arm64"
    sha256 "222a114d65f2d3d7fd5efe44171b1f5bd039c6afd1ebd0e0f60074165250aa22"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-164828-e0309a8/sideshow-darwin-amd64"
    sha256 "8b9f5378c5bc7b6103b0b3c9ca9d90986860e3bce3310af5e55e755a4fdb38b6"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-164828-e0309a8/sideshow-linux-amd64"
    sha256 "dd43deb72ea25b6f4a14ba387c445d7c4b8134aa44951b6caefc9a05e32e550d"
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

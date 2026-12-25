class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261225.201750.4923db0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261225-201750-4923db0/threedoors-a-darwin-arm64"
    sha256 "e3e70bc77a56ef8dfddab0a6fc391bb9c8bd4ef0a66654fadfb42c1a352339ee"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261225-201750-4923db0/threedoors-a-darwin-amd64"
    sha256 "116bf6a5e33d8139302d6c6f8c116a1fce6d765715f3bc9ea6870bb36a0e1683"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261225-201750-4923db0/threedoors-a-linux-amd64"
    sha256 "65e8ca571172b789838cc9f96d776645262545e851a0400683bd801348f2dad1"
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "threedoors-a-darwin-arm64" => "threedoors-a"
    elsif OS.mac?
      bin.install "threedoors-a-darwin-amd64" => "threedoors-a"
    elsif OS.linux?
      bin.install "threedoors-a-linux-amd64" => "threedoors-a"
    end
  end

  test do
    assert_match "ThreeDoors", shell_output("#{bin}/threedoors-a --version 2>&1")
  end
end

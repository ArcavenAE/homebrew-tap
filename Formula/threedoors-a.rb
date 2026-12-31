class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261231.200102.658c3f7"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261231-200102-658c3f7/threedoors-a-darwin-arm64"
    sha256 "501bcd0d0971b3e423c186eeaa3af20cef345352b5867248a02d767bfe81e413"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261231-200102-658c3f7/threedoors-a-darwin-amd64"
    sha256 "0318394c8f62b3b263edb05c10da484457b0bebe7e0cfaac69dbf4257a070470"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261231-200102-658c3f7/threedoors-a-linux-amd64"
    sha256 "f8a82da19321f71389be0e6fa682d4bf5d117d55dfea3dd14baa56e68fb58304"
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

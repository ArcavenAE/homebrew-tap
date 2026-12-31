class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261231.192116.026fb48"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261231-192116-026fb48/threedoors-a-darwin-arm64"
    sha256 "af5bf0ffa41e1c5c5c479a21f54dbe9b52b8be19a6279132d0164de725c7eb78"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261231-192116-026fb48/threedoors-a-darwin-amd64"
    sha256 "55dd1b57cc3601758605b3b4740dd07caf9296b9a20be30cbbb52c6e8a5ceea2"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261231-192116-026fb48/threedoors-a-linux-amd64"
    sha256 "d21bacdfccb0a5e62ff332516527a3a8d1981a238a9456f2cb3455117022cef6"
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

class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261130.054612.3ce866e"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261130-054612-3ce866e/threedoors-a-darwin-arm64"
    sha256 "c9dbbe25b6e3969fb7b060a085b2cd9b56e29f5eb501210b6b84a2cd87c93a25"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261130-054612-3ce866e/threedoors-a-darwin-amd64"
    sha256 "69394655a5b0d49cdef8438cd186ce17365a07ff55c47162ef0d86c697cb596a"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261130-054612-3ce866e/threedoors-a-linux-amd64"
    sha256 "606e540bd78def53e386fb5c7bf24ef959296bd281f367daa65cefd6fa5229c5"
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

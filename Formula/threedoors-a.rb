class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261130.050808.b4999bb"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261130-050808-b4999bb/threedoors-a-darwin-arm64"
    sha256 "cbc0f7fca6145fa42560041ea92d9d560e2130ed65b7d0abcad51df814b90017"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261130-050808-b4999bb/threedoors-a-darwin-amd64"
    sha256 "a5dd773681925e10f5b2db95249b74b3b59e629eb9ca5918e124ea0a593ac73a"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261130-050808-b4999bb/threedoors-a-linux-amd64"
    sha256 "82292ee7f7cda4c0bfde7ce4f98912293e747266af1215e504e7bf4a5a6d3373"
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

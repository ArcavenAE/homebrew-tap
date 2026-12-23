class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261223.084426.de7c9fe"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-084426-de7c9fe/threedoors-a-darwin-arm64"
    sha256 "512ec47a052f531999d39e386474725602a09e03cd455a7c6a62d4883eeb4822"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-084426-de7c9fe/threedoors-a-darwin-amd64"
    sha256 "468cf31656b666ff5ca46abe29f8593d9ebd87031e471345fcec4c62868b3ecb"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-084426-de7c9fe/threedoors-a-linux-amd64"
    sha256 "e69ee4c5a9f369755aabb3ada692bfc8186556a887ac98cf078923751447ff86"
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

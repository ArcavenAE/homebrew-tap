class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261225.194246.b11a2e2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261225-194246-b11a2e2/threedoors-a-darwin-arm64"
    sha256 "4d49342fa2f432029b68a1e244d1ee4a77db910837d9ea029515dfba9c70d3f4"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261225-194246-b11a2e2/threedoors-a-darwin-amd64"
    sha256 "f1ff7179cdba6e50463b6f28775f2b5586aebc0d116648259f99f0edd7709d54"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261225-194246-b11a2e2/threedoors-a-linux-amd64"
    sha256 "3576dc5b53af8064ddb916bd70ebb42a6bc7ac6229059dc1c9494a4fb2c4a681"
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

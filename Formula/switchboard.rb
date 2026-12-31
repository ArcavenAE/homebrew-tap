class Switchboard < Formula
  desc "Low-latency encrypted tmux session router"
  homepage "https://github.com/arcavenae/switchboard"
  version "0.1.0-alpha.20261230.051138.f9afc7f"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/arcavenae/switchboard/releases/download/alpha-20261230-051138-f9afc7f/switchboard-a-darwin-arm64"
    sha256 "1427d6ec4a3c6c85308feafbfb4beabfd62a56c72eb7c2dfd499973be52cbb1b"
  else
    url "https://github.com/arcavenae/switchboard/releases/download/alpha-20261230-051138-f9afc7f/switchboard-a-darwin-amd64"
    sha256 "cfaf3d27bf42169c2af45f96b96a7c9bbb933e7b188b639bded3b65cbab9ee14"
  end

  def install
    binary_name = Hardware::CPU.arm? ? "switchboard-a-darwin-arm64" : "switchboard-a-darwin-amd64"
    bin.install binary_name => "switchboard"
  end

  test do
    assert_match "switchboard", shell_output("#{bin}/switchboard --version 2>&1")
  end
end

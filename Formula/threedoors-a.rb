class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261223.080752.317fa76"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-080752-317fa76/threedoors-a-darwin-arm64"
    sha256 "0bb394cf5dec96d8bb3fd1f7353ab95a87840a895604bb9716fbb5210344b09c"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-080752-317fa76/threedoors-a-darwin-amd64"
    sha256 "1510e94b71bd270547804e1d6d9b7341be2fbbdabfa76693759b5b8bc3c76f3a"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-080752-317fa76/threedoors-a-linux-amd64"
    sha256 "f94931ae8ee5b55eb52d9abcaefdaea39256252b30b3ced7f073eb9b83eaa1dc"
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

class ThreedoorsA < Formula
  desc "TUI task manager — alpha channel (updated on every develop push)"
  homepage "https://github.com/arcavenae/ThreeDoors"
  version "0.1.0-alpha.20261223.073630.27fb5eb"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-073630-27fb5eb/threedoors-a-darwin-arm64"
    sha256 "4fc10f4997e73b6fea23a962670746804fe7b3f7f04985488e9fa8c0a81fb098"
  elsif OS.mac?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-073630-27fb5eb/threedoors-a-darwin-amd64"
    sha256 "7167c9331bc58de2bc56631aafaafcba430436d5ce60d8ae9b4ea0c11010aae8"
  elsif OS.linux?
    url "https://github.com/arcavenae/ThreeDoors/releases/download/alpha-20261223-073630-27fb5eb/threedoors-a-linux-amd64"
    sha256 "485b54addb9e35042ff8b178f585f2b95f0e79d096740bcc52942159490341e2"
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

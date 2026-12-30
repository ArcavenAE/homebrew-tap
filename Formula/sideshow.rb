class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20261230.181444.7ef49e6"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-181444-7ef49e6/sideshow-darwin-arm64"
    sha256 "00dbf19e637fc64e86e0349f64f68e179be09cdc0859fb3896167a32708b6232"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-181444-7ef49e6/sideshow-darwin-amd64"
    sha256 "c65884a88bf8c107e2e15a037193b77df8b4e190b09d64ae813d0d9c1bf8f52e"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261230-181444-7ef49e6/sideshow-linux-amd64"
    sha256 "fe926367959b2b3fd53c2203cd940b53d166d22c41cb82c3782102a59f77c309"
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "sideshow-darwin-arm64" => "sideshow"
    elsif OS.mac?
      bin.install "sideshow-darwin-amd64" => "sideshow"
    elsif OS.linux?
      bin.install "sideshow-linux-amd64" => "sideshow"
    end
  end

  test do
    assert_match "sideshow", shell_output("#{bin}/sideshow version 2>&1")
  end
end

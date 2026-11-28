class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20261128.194213.1e5ad7f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261128-194213-1e5ad7f/sideshow-darwin-arm64"
    sha256 "a53eebed7ccd6403e82be49169403270cb86ec84870ab306475625b266a3e0c7"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261128-194213-1e5ad7f/sideshow-darwin-amd64"
    sha256 "832dcc38de2226c4c8e3a94b4f3180b8be2a5ddfd48023c68e8c39ed89226805"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261128-194213-1e5ad7f/sideshow-linux-amd64"
    sha256 "30239824e636909b278468d6a6e4a10f2b3f901ba576877432361a24434b2e99"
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

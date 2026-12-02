class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20261202.193638.9f6dac7"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261202-193638-9f6dac7/sideshow-darwin-arm64"
    sha256 "5074f5d150e5b46608264f1ab151a95f0b48633fc205f7d12cea1322e5c3e674"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261202-193638-9f6dac7/sideshow-darwin-amd64"
    sha256 "e346e9caba85f4b98d38a521451a9e9536a479bf34db8d305809f4f9754378f9"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261202-193638-9f6dac7/sideshow-linux-amd64"
    sha256 "11e979992543d505d4283c3cc89bf85ce000bdb1a5906927963b452e4173fd07"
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

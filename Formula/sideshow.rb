class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20270101.090001.131db68"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-090001-131db68/sideshow-darwin-arm64"
    sha256 "3dbd980444dbe22e0863301f97f464d0f9362cdc5847b9edf52d23fca7c37456"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-090001-131db68/sideshow-darwin-amd64"
    sha256 "9b38ac1a4c9bda6dd1a4678d86706d6a1a972aca6590926e9afcb1521a343b38"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-090001-131db68/sideshow-linux-amd64"
    sha256 "6762ad2971af52f4b4f4eb7cda2e1ca6e32b20e29257f893181a5cd56a387142"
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

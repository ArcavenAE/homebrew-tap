class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20270101.164241.308ecb2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-164241-308ecb2/sideshow-darwin-arm64"
    sha256 "4f25f211773f274a433ff6f162c5be176e444ca43c0e12036f3119b68ff59a59"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-164241-308ecb2/sideshow-darwin-amd64"
    sha256 "efefe2ce27a109b82b0a8da4f714253cd6ca57c6282892bfa0fdb52ba91e34cc"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20270101-164241-308ecb2/sideshow-linux-amd64"
    sha256 "7f3ca389b596989249390762c679ab913b62ec83818bd7fff37a5d4dceeb1052"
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

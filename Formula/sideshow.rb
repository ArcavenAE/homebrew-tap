class Sideshow < Formula
  desc "Content pack manager for AI CLI tools"
  homepage "https://github.com/arcavenae/sideshow"
  version "0.1.0-alpha.20261222.231052.47d8dc0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261222-231052-47d8dc0/sideshow-darwin-arm64"
    sha256 "eed1bcdf5bd42d625393cbedd7bd787dff6ba01530b4b4a8170d3254ee6c6122"
  elsif OS.mac?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261222-231052-47d8dc0/sideshow-darwin-amd64"
    sha256 "8b82f6759ca8039f49045b940c1ad2de6b4ffb512a285ad70a9f2711b6408144"
  elsif OS.linux?
    url "https://github.com/arcavenae/sideshow/releases/download/alpha-20261222-231052-47d8dc0/sideshow-linux-amd64"
    sha256 "9ea3728538eef8e2f6a2e3cde625dd7a844d0ddd5533e594d0aba946cec91c06"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.054510.e1a765d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-054510-e1a765d/marvel-darwin-arm64"
    sha256 "ca1b0605e210e3b0bad85fd080ffbc3d366386688a7480f617ddf77ff78ef329"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-054510-e1a765d/marvel-darwin-amd64"
    sha256 "ca13ab7f7c066ff28181fdb4c361cd79b4e91f59c00d5ac142ac96d4464ce782"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-054510-e1a765d/marvel-linux-arm64"
    sha256 "a239206ce52155add5cb43113962619de50e0524668cbcb2a7dfbc5ec245b677"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-054510-e1a765d/marvel-linux-amd64"
    sha256 "6c7f0806a2138b1136584ae66655f55e638ab567615eb05e14fa79c109618d37"
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "marvel-darwin-arm64" => "marvel"
    elsif OS.mac?
      bin.install "marvel-darwin-amd64" => "marvel"
    elsif OS.linux? && Hardware::CPU.arm?
      bin.install "marvel-linux-arm64" => "marvel"
    elsif OS.linux?
      bin.install "marvel-linux-amd64" => "marvel"
    end
  end

  test do
    assert_match "marvel", shell_output("#{bin}/marvel version 2>&1")
  end
end

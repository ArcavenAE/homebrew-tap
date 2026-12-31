class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.153949.9ab5afe"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-153949-9ab5afe/marvel-darwin-arm64"
    sha256 "02005d2b506bc65750da8d96ab55a2cf682171159d3772393e6a5c2db1f43929"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-153949-9ab5afe/marvel-darwin-amd64"
    sha256 "ca9e1580030c5f4357cf9451dfc870487d476a57eac0d0e019390af20010a58a"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-153949-9ab5afe/marvel-linux-arm64"
    sha256 "5927ebdb7944ff884c32db841da3f3cd52b37bdcd519594667da60c40b3d4fb4"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-153949-9ab5afe/marvel-linux-amd64"
    sha256 "01839a52bdc0a01d3951bd5b6ecc676600a8bd78ef456094a84a882663bad8fa"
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

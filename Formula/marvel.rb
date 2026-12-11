class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.054455.bae23af"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-054455-bae23af/marvel-darwin-arm64"
    sha256 "45ac8e865f0e6b40dabfbc4e4ee573cbbd15995134b6f9201fc28391c0a9d00d"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-054455-bae23af/marvel-darwin-amd64"
    sha256 "dd3b15ffe3bc1dec0f4a0d6f404a71b903dda3fa0135487d8a9d3d6d36bfac0d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-054455-bae23af/marvel-linux-arm64"
    sha256 "ee3a011aed87cc900f7d4638817acf6825f8d66119bbc9897a5a7782d43a9bc3"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-054455-bae23af/marvel-linux-amd64"
    sha256 "eb525c9e62e54389b9688fd9aa82e0ec5661ee4066fd14c9072620a39d23c8f4"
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

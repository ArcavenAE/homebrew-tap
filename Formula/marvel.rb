class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261219.232051.6480ccc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-232051-6480ccc/marvel-darwin-arm64"
    sha256 "676bc1fbedc7062e3b26861e5613ba9730365a7b19bcb1052a25fce7152719d7"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-232051-6480ccc/marvel-darwin-amd64"
    sha256 "cdd8d2083f17c43bc4c9354d42e3f9cd4d1ff6c67cfc3f40212bf1a7575ad9dd"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-232051-6480ccc/marvel-linux-arm64"
    sha256 "9eb7a3451614f647d8bdfd0d0dca54a6d3b696ee5ea559e64b86e6e69b7ce6dc"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-232051-6480ccc/marvel-linux-amd64"
    sha256 "8a667ce8c787bd66d96296b12a085351bdcb30b1cbf73ed59d55f0013dc9858b"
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

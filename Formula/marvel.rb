class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.091242.fb948e2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-091242-fb948e2/marvel-darwin-arm64"
    sha256 "c42f96c4e04ba9d501bb56cbd562de0b66f525627260344bfdce0cb4373c6f57"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-091242-fb948e2/marvel-darwin-amd64"
    sha256 "8a3de237c264164c39a125911589620b165356281fdc3ae3778539e2000595e9"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-091242-fb948e2/marvel-linux-arm64"
    sha256 "f77beffe7c37e8e72c7a900970caf44b523e418f846ea80357ad9ac620479ada"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-091242-fb948e2/marvel-linux-amd64"
    sha256 "8da3bddbeabc904b80c6b7d1756ff235f4004907c3ba4aec3945bf7aed81970a"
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

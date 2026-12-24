class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261224.030151.b8baccd"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-030151-b8baccd/marvel-darwin-arm64"
    sha256 "eb3054c70879893ba7ea59eb54e4da8a837b6875826d8e19e20df03e6d7d4fc9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-030151-b8baccd/marvel-darwin-amd64"
    sha256 "5fb4911cc8b1965d374de2384d7afd8c1483c9bf1d10c53149903bbea5209bac"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-030151-b8baccd/marvel-linux-arm64"
    sha256 "84bea8f42d5e0654be5e5baab2a8f26c5a32222ff28389f694a785fd9ff1221d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-030151-b8baccd/marvel-linux-amd64"
    sha256 "b13e934a3e72e0c8f6c000f6a1873ddf950618428f06ba378bab65849601fb26"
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

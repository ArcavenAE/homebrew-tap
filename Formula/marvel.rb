class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.012634.796e152"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-012634-796e152/marvel-darwin-arm64"
    sha256 "a9e0e87693a2693e395006173499d5146bd8f8e7a137ab71618dc96c3355d792"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-012634-796e152/marvel-darwin-amd64"
    sha256 "ec85eabadeb3f09cfc6b26dc654050ce16e7c21f47a970673bf708498f690398"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-012634-796e152/marvel-linux-arm64"
    sha256 "2f69430d566f92cbfd3b6db913e09baaa6d9ab9bc04d11897492315a49e7c0f6"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-012634-796e152/marvel-linux-amd64"
    sha256 "05314e75655cd8ce982e8e4e6574b5abd717396baf2e2d5327bbf162f0327e68"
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

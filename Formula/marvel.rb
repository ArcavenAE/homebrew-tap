class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.130501.12ca606"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-130501-12ca606/marvel-darwin-arm64"
    sha256 "99a495390d47f789296aa2ba0eb900d0fb832e524376176fd40877a759b5454f"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-130501-12ca606/marvel-darwin-amd64"
    sha256 "7110a46d54c77da467a110d2246b55c46a77358239960527da8bbbbb417a8dd4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-130501-12ca606/marvel-linux-arm64"
    sha256 "c79fc1c26f00a275874ae699b09cbab09724a5a041cbbef29078a3152897b44e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-130501-12ca606/marvel-linux-amd64"
    sha256 "05866fd7804e807c803b1f21dece1ae16714b6b7d35490121ffd6e6aa668e892"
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

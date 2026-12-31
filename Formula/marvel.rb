class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.024513.049355d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-024513-049355d/marvel-darwin-arm64"
    sha256 "696a35ec078102e2caaf6167d0e31b4d05bedd328ff64eeb9832ac1446985d9d"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-024513-049355d/marvel-darwin-amd64"
    sha256 "bf5287138c95c98b1479923bba5992eefb3350bb9e68972286b676d72b436570"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-024513-049355d/marvel-linux-arm64"
    sha256 "59da107867baedf68c5bb4ed69b9a866e0f0a2c20e61fd26ab77e219b6ac4005"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-024513-049355d/marvel-linux-amd64"
    sha256 "428a40a32f479ed2faea85fb8e4129e184d9aca7f26bd6e5af88c6eadcb4c7a8"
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

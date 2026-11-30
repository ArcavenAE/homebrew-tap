class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261130.055440.8863e5a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-055440-8863e5a/marvel-darwin-arm64"
    sha256 "41c2341dadf20ad5f45ea7d2d01d20e8735c565781007d150606f134f0464ceb"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-055440-8863e5a/marvel-darwin-amd64"
    sha256 "912c12a40a02daecaa105d50b9624635daa4c0cd6b67a795f1c291beac138d78"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-055440-8863e5a/marvel-linux-arm64"
    sha256 "b8062a545f92d45645213f51cb1660dd207865b9b07612eab280243317df7355"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-055440-8863e5a/marvel-linux-amd64"
    sha256 "b1d4f4e53b66c3d2f27092a6838b9e4c357d3dfe6fe182d1eaa3fe88cfc54254"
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

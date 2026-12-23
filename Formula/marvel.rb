class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.181808.617d160"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-181808-617d160/marvel-darwin-arm64"
    sha256 "7e4b549095d9f6018c75b83d5baad6d7c9f83c336d128c6657e66ba151343cd5"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-181808-617d160/marvel-darwin-amd64"
    sha256 "342bdbeec903b28fc9338406f49f8f362d4a144d3279eed26cee5824d82526aa"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-181808-617d160/marvel-linux-arm64"
    sha256 "4a32b2d791ee20a53e5675a8f7bd1679c67f662e573c2f246cb9def1cbd8024f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-181808-617d160/marvel-linux-amd64"
    sha256 "d10acc07a18e860b577c9a51d3106743613663645b565f547fb19341bc17ce7f"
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

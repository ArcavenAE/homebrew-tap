class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.140719.c5d1652"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-140719-c5d1652/marvel-darwin-arm64"
    sha256 "19a47baeb53bee9459f964d638059a3ab1359e484eea4f53b8e6f2243fceab49"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-140719-c5d1652/marvel-darwin-amd64"
    sha256 "3e7b41b666bf4a3785875bc46a183067142e789f74f1b0edefc58b1813443844"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-140719-c5d1652/marvel-linux-arm64"
    sha256 "01aa4d73d96973d606f6ce6b46086c489b4a168e77af83e3dcf8c2dba5a1dcdd"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-140719-c5d1652/marvel-linux-amd64"
    sha256 "6dc88515d1d9bd50a876c0914c37150bfbf52079a0b1f6cf21c6228f3780d55f"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.082557.831317a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-082557-831317a/marvel-darwin-arm64"
    sha256 "ff61f7c285c7c4033aa1d087ad10d84c6fc017448381b2f653cfe1ce481af77a"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-082557-831317a/marvel-darwin-amd64"
    sha256 "05c9fc1a3c109096c62a8b1526976e2ec73e0d0ca0d1d76d8907513d59b5253c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-082557-831317a/marvel-linux-arm64"
    sha256 "6f2c582fe66ef9d3f90d8c67a00191e8c83ef319279297096540d1634d76d6c7"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-082557-831317a/marvel-linux-amd64"
    sha256 "ee050b33634d9651c0522c84a7ce9a1dc9319b298e2b111537b28158a6cef255"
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

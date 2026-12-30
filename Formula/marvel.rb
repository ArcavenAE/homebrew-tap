class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.184040.c31b1a1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-184040-c31b1a1/marvel-darwin-arm64"
    sha256 "a5fe68e7f7f27c9d2b53595c166926a4b07c1e45700ce1acda54826e5e152cb8"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-184040-c31b1a1/marvel-darwin-amd64"
    sha256 "eae8c2f7814ec49f46bcba285fe06ebdc68ac1c180493e8b9fecbb3d7a9f7c95"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-184040-c31b1a1/marvel-linux-arm64"
    sha256 "2acb64e4854d49e0c725015aa545fff4974000a25478a78cda6023e448c49072"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-184040-c31b1a1/marvel-linux-amd64"
    sha256 "8ecd7c143d6f727f21496b9b092ee6fc63a641eee89f8222aa942d0665eadf8f"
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

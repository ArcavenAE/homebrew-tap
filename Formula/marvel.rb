class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.052758.9fc9cad"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-052758-9fc9cad/marvel-darwin-arm64"
    sha256 "369b4b52a18d253850c9d354f7eda0a59e653e75180e4bd571703e1d3c5fbf0b"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-052758-9fc9cad/marvel-darwin-amd64"
    sha256 "6d7391d600aed504e5b900ec03440625430daf0b15f09ee31b313007d247cd3c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-052758-9fc9cad/marvel-linux-arm64"
    sha256 "2a716e1a28f5bfbd9c45144f7f41e7ea24c7373e19a65f1fc32b18713f349fc3"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-052758-9fc9cad/marvel-linux-amd64"
    sha256 "33599687476b108941016cae8c5f7a6b484ba5bebbfebda01ca81fcb4f961e25"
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

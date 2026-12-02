class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261202.203253.3b19e99"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-203253-3b19e99/marvel-darwin-arm64"
    sha256 "3a6a2ae1cc82d91637c02977de1111c37a303a6238e4b4cfe2ecf285bb1848ec"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-203253-3b19e99/marvel-darwin-amd64"
    sha256 "f1babf8e31f7241bf1f90686e03d091e894f64338d65a02bda336916755bf1d8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-203253-3b19e99/marvel-linux-arm64"
    sha256 "c093211bf4b90376454b2cd6c54e7b7cc1f830e09e60614a894a90347f807ae4"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-203253-3b19e99/marvel-linux-amd64"
    sha256 "572d6642f6f3b76b853208c76d91fcb1c24aa25dd1dd2817352868972edacdb0"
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

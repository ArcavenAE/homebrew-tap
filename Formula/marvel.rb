class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.052928.3edda6b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-052928-3edda6b/marvel-darwin-arm64"
    sha256 "8626d7cf3414ef83c97a630fbc032c7382a8c4d5b37173965959c66c3475d968"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-052928-3edda6b/marvel-darwin-amd64"
    sha256 "debb0a9424aa8303096aefcf24bd29d3a3044becf015fe614ab9a72f3e46398a"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-052928-3edda6b/marvel-linux-arm64"
    sha256 "b35b0595c710adb6e5d357d5ca622b7f5dfeeb1728bd043337a78ef4a0358777"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-052928-3edda6b/marvel-linux-amd64"
    sha256 "c9049cb64d982e0523f697527cdfd327ff9012cd64e7f58afff5b281dc4d80c3"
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

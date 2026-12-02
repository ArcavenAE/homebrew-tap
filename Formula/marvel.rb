class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261202.195601.75b097a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-195601-75b097a/marvel-darwin-arm64"
    sha256 "b35aebf13a7dc3a9ede9486f708340d6dfec638d4f06edb8decc623edb69ba0f"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-195601-75b097a/marvel-darwin-amd64"
    sha256 "b17c938c99b34551938fd25b0b5e83c7202bcfdab229901ea0a21792e97aa044"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-195601-75b097a/marvel-linux-arm64"
    sha256 "bbdce60fa60924e2f4f8da19d6d0640125c01daf025aad1b8a405e4638a10816"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-195601-75b097a/marvel-linux-amd64"
    sha256 "6868ce2df79de07ab461ce406807a1051e9f8c3c14291ef00eb9e48e9b058035"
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

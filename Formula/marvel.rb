class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261222.104949.5ebf1c3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261222-104949-5ebf1c3/marvel-darwin-arm64"
    sha256 "80ea243e54176677edf3bc2c65a8538d20999f35add03e6fe9f13179568b9ebb"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261222-104949-5ebf1c3/marvel-darwin-amd64"
    sha256 "3107a81035125d53eb2aa8ab243b20673ad3851024707fb2275ad988ea060770"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261222-104949-5ebf1c3/marvel-linux-arm64"
    sha256 "35ed0b2df59043202cab0dec3bcc73bbbca8d9b8775fee9918964cf600b0baa6"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261222-104949-5ebf1c3/marvel-linux-amd64"
    sha256 "5cea09705c61a97ff27ecaaacae75105bc299e5560fbf2ddf42cecf06c476add"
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

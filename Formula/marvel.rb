class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.184156.3af824b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-184156-3af824b/marvel-darwin-arm64"
    sha256 "782dbfd39fcf8a7052c83f380bf4611aea75d2c80ecd8b6af9140f0f81e95fad"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-184156-3af824b/marvel-darwin-amd64"
    sha256 "4398030fcea6bcec77a889e1cd322909b61db42111cc4b6b66a3706775831316"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-184156-3af824b/marvel-linux-arm64"
    sha256 "3e8d1c2e5a2607f074181ce12ac526ada84aed534ae93352c751fd9098dde79c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-184156-3af824b/marvel-linux-amd64"
    sha256 "c1250851b46bca21c68880656240c98f61541013cfe46ef499f87f3f35e3e98a"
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

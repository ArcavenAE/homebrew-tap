class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261224.043556.9705c9a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-043556-9705c9a/marvel-darwin-arm64"
    sha256 "e23f7c5b10450e97dd9e3a71d5cc6a27b5d4030de97324c168366f127c5ae9a5"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-043556-9705c9a/marvel-darwin-amd64"
    sha256 "d4e4d159ccb0fa8caf08c25bdce2d0f2b830b7ebdeb99a7a05a301c5a3122ff1"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-043556-9705c9a/marvel-linux-arm64"
    sha256 "785c85371033f1df7178361e56c1adb0fc6d3edfd69ed08eb304c5be0043c85e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-043556-9705c9a/marvel-linux-amd64"
    sha256 "68feb9d3ff7114cc3b61721df7aeb6bb8ac20dcd0f50b18deac5a97fd3f14991"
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

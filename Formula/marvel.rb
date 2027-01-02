class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.063542.d51d7c0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-063542-d51d7c0/marvel-darwin-arm64"
    sha256 "81a582b126f0665b003fbb4ccccd9bd6e494fe52adca82005025767f075cafe3"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-063542-d51d7c0/marvel-darwin-amd64"
    sha256 "f9ed81d8d8a5cd967cee73651d88b9f81deac0e57022f217fdc20bef56728280"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-063542-d51d7c0/marvel-linux-arm64"
    sha256 "8cadf7b7ed85bd036051f1e56b957446829c1effe7023e285cb36dc0b4c6f228"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-063542-d51d7c0/marvel-linux-amd64"
    sha256 "41a88134ddb2565367e44b4e9e41e379bc9407c1a8d4852843934d16911d88dd"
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

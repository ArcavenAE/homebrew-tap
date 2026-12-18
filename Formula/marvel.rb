class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.001935.bd1c52a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-001935-bd1c52a/marvel-darwin-arm64"
    sha256 "793ab3a237cfaf3d820e8b0ad19f767a33a54ec2ae3fb3628646f62f59acebce"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-001935-bd1c52a/marvel-darwin-amd64"
    sha256 "59a340e3a18c931a0edd0262d39cb236961c8799c9999f3b19f93478bff90c99"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-001935-bd1c52a/marvel-linux-arm64"
    sha256 "ae0f650443aa2ad1b0074af6fbaf1a370a03fc225621b9322e81913014f5225c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-001935-bd1c52a/marvel-linux-amd64"
    sha256 "dac88b3ce9f11727e748cfde54a662ff1a97d81fe0312296ea4175c5fe6d0bcf"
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

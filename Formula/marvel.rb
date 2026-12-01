class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.005418.4eb7c9b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-005418-4eb7c9b/marvel-darwin-arm64"
    sha256 "26bdac2b1cbafe8025e21a537641585ca8d888e43b42018dd813bbcafcd23721"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-005418-4eb7c9b/marvel-darwin-amd64"
    sha256 "cbf523e7b842235d3709287b045e4f84588786013ddbaa8490cb35daee69c0cf"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-005418-4eb7c9b/marvel-linux-arm64"
    sha256 "2a99d570e74215220d5614e60786c7c054778758ca7c5034e64cf2682f757468"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-005418-4eb7c9b/marvel-linux-amd64"
    sha256 "7c45626560c1c3e62890718303c81ccab3c120698d09e1f4de74eebcbd06067f"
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

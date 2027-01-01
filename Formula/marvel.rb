class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.054614.02c17a1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-054614-02c17a1/marvel-darwin-arm64"
    sha256 "8462899b4cf1ea6e4f05406c954a9f449d66785bcd6cfa5dfe159c3d8877f796"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-054614-02c17a1/marvel-darwin-amd64"
    sha256 "31f5b1a0fa8e6662a265c5d6053f82b81be017cfe63426baafc8e3d2aaaa3a70"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-054614-02c17a1/marvel-linux-arm64"
    sha256 "e43150a33e14832be53c7a592fc6252b0bee06b215cb240b1f1035d233a95622"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-054614-02c17a1/marvel-linux-amd64"
    sha256 "e2b167c4ed2f20bda03703cf52f238c4961ef382ebcfbf2e8dd47337c394bf3d"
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

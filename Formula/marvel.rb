class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261204.110355.18a28a2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-110355-18a28a2/marvel-darwin-arm64"
    sha256 "2c845499e765b9b02ca0ecea146024b6699c801e4c4a22c6eccf17af12477dd5"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-110355-18a28a2/marvel-darwin-amd64"
    sha256 "d69f5a560ead8e2c8d1caf22ad24f2eaad6ada59c6f7779b72ff7240ba3b14c8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-110355-18a28a2/marvel-linux-arm64"
    sha256 "1883a8fb33b0749830a0f3d6590bb0714f341ae736aad7de494f065f186fce3e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261204-110355-18a28a2/marvel-linux-amd64"
    sha256 "229dc274c498b64c61cbec792e2e15b11be0babcaf160acc11c4087cf727f814"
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

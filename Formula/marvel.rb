class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.213238.74f841d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-213238-74f841d/marvel-darwin-arm64"
    sha256 "4ebfe309e8474d326fdb896783f7b616b4c097bffcb782a4f5a4fcaf1349e2a3"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-213238-74f841d/marvel-darwin-amd64"
    sha256 "f7b1de2f45bbcfa6538fc652767f1a4e4904d0234490b7db89c8e371dca1be04"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-213238-74f841d/marvel-linux-arm64"
    sha256 "2ae302215a6e0de324ec9711f95d5b5ad071d27f395cb7ca91450e0a33a809ed"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-213238-74f841d/marvel-linux-amd64"
    sha256 "a279634f52ef999d19a2c9e0e922f5ae199380304126dec1aac7cdc4681b51ea"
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

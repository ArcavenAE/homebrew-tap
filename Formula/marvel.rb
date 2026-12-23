class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.213823.07675a3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-213823-07675a3/marvel-darwin-arm64"
    sha256 "0ead3e22a6f471b52477504e28005f34765b849590a365fc5cd5bf84c15d4070"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-213823-07675a3/marvel-darwin-amd64"
    sha256 "cbc77ee608ef495b86d20d9ea0936360bfbf0b0414361e28710d564fecd40ce8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-213823-07675a3/marvel-linux-arm64"
    sha256 "600ec9f251ce8d8aa25b246971e3ba0123615df63ace9a9a5743c50a33695716"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-213823-07675a3/marvel-linux-amd64"
    sha256 "37a241cf814598d76fdb5c9ec82d0dc972ef9200e5f30e0d2e46dc80f85a9ce0"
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

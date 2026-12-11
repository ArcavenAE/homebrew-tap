class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.030334.1bc1621"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-030334-1bc1621/marvel-darwin-arm64"
    sha256 "a9563305cc9adb3b0988b4757a09e03456be6057f13ab02ef3c6ec2c223f7139"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-030334-1bc1621/marvel-darwin-amd64"
    sha256 "bfc60ece8e9bbbde65e479214c7689adab81045aa6a396da6c494c976460a6a9"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-030334-1bc1621/marvel-linux-arm64"
    sha256 "ffb5b09fd92c5fff3203873f8d04df56e9cd5b31df55c6a66ce978c06fb0f13b"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-030334-1bc1621/marvel-linux-amd64"
    sha256 "4e4cdf3f07319c17cb8131f32e1a9388692c82baaf09142fa0bb40fa357620fc"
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

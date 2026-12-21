class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261221.221819.04e4ce7"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-221819-04e4ce7/marvel-darwin-arm64"
    sha256 "0aea34a3dadf6834a3e717bc1e9032ab36d885f24a4d73def530ee82a5fbd601"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-221819-04e4ce7/marvel-darwin-amd64"
    sha256 "3ff16ac62b0eac5ecf2d636cb1079bd250985a91777fdbf1b234277a14f68219"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-221819-04e4ce7/marvel-linux-arm64"
    sha256 "ba40757e693da49e08c779524b35ae6c0e7bc3353a9b9dead78e459e75129643"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-221819-04e4ce7/marvel-linux-amd64"
    sha256 "b7190a8ff05155c132d7319544e9a7d0ca0d1b2385b52a4734b8991d06ac91d7"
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

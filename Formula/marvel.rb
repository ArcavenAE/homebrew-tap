class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.094530.56ad001"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-094530-56ad001/marvel-darwin-arm64"
    sha256 "87346b423ece8fa86882ffa3009f4ecd05c8f77118bb2c34903eb3464b0b49ab"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-094530-56ad001/marvel-darwin-amd64"
    sha256 "a418b31916f8e387ecb16886bd4691e580281b3d642b178533547c23e4865cb0"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-094530-56ad001/marvel-linux-arm64"
    sha256 "ad9732d60a9b621ece64b4783bc83fcfcb93f09a53592005b34cbb49041b5682"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-094530-56ad001/marvel-linux-amd64"
    sha256 "0cfe228641853ae26afeb889b55e7265ecb6fe112bae45c25b91e7680d2c2609"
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

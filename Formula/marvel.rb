class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.100958.a45ee7a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-100958-a45ee7a/marvel-darwin-arm64"
    sha256 "71f5454f721a467e3d5eb444f2671543565082715edb387a818f950caaf9ce98"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-100958-a45ee7a/marvel-darwin-amd64"
    sha256 "b84d44ecd036e4bac461048834242df3e2a9ee03f8dd0afae283a4cf4ca2f76c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-100958-a45ee7a/marvel-linux-arm64"
    sha256 "67f361f3771e30cf1676796c334f731b5099c41d7f224100a827f6898179e0fd"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-100958-a45ee7a/marvel-linux-amd64"
    sha256 "5df74f2fc81ce6f7dbf7ad1595d24ed5399df0693010e7aad4ade23d40ac3c9e"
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

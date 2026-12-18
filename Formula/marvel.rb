class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.220730.2e85c1b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-220730-2e85c1b/marvel-darwin-arm64"
    sha256 "d9370e019d6981c400a97559c3865ebfa60091ce2c238d2525954693fb5289db"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-220730-2e85c1b/marvel-darwin-amd64"
    sha256 "a3ef2bd55f98ef38ec11f7969cee719251ffdd958ea59584be1cf3adb9c7f2f8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-220730-2e85c1b/marvel-linux-arm64"
    sha256 "880994077649918ef6f22f9c68f0ee790303017477b37181a8b506649ba0d87f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-220730-2e85c1b/marvel-linux-amd64"
    sha256 "2d287107be3478e3f0f5533dccd2484e0b83fdf9a458607b84ac773ab216c0e3"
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

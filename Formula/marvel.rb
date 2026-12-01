class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.013233.e629f10"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-013233-e629f10/marvel-darwin-arm64"
    sha256 "d4af8dc8ac21ee7a814a55093b1c4fabd8dd405bab91ded5880d07728e4dc151"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-013233-e629f10/marvel-darwin-amd64"
    sha256 "bf19acbf2bae6d9ab9da1e2ee03ee306e0c9ec1f6f6a685058def451b1395b49"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-013233-e629f10/marvel-linux-arm64"
    sha256 "5eb9f83d26c47526db22df94468d34f6fbb1bf606266a05c68297f8a1673552f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-013233-e629f10/marvel-linux-amd64"
    sha256 "40ba0e70e21c7efc4bca4280ff6c786e53bb50e7b42e2970fa017621b9b4e8a0"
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

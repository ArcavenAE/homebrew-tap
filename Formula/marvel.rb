class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.204239.0a76355"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-204239-0a76355/marvel-darwin-arm64"
    sha256 "fedd5dfb957f99b01ae2f6870868e8d84c87fe3341557d2140e8c727ac6a87a5"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-204239-0a76355/marvel-darwin-amd64"
    sha256 "41ebc1bcba19e8be9b822e804618df3a4313e642be495bc51abd7da8735bb2f3"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-204239-0a76355/marvel-linux-arm64"
    sha256 "a49285d6870b6da2f507672b0f15d4f2b7a1c63b00a11fbd05acda9b309a7c76"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-204239-0a76355/marvel-linux-amd64"
    sha256 "85dbd1f39535ce66871f3098be1dcee95647a5d93078ce0498bf5be2fd285c49"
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

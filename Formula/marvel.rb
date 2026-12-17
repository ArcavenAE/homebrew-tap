class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.032805.b5df64c"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-032805-b5df64c/marvel-darwin-arm64"
    sha256 "0f78c0e0b0ac57078da4a2a8001b8ad77265ece59f68e4e27e810defd93ba5b9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-032805-b5df64c/marvel-darwin-amd64"
    sha256 "35b1ab4e867cf221becb6d5faf041cf624e8a25a4654f3de786eaeae83e078ed"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-032805-b5df64c/marvel-linux-arm64"
    sha256 "78256380ebbb54fed07ad6a6d76f0b5b371a9a98366946fb47adba17052638ea"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-032805-b5df64c/marvel-linux-amd64"
    sha256 "f520e10f4ad95ebeb32fa07ecc940bfbef7d37ddc4df8a787c2f1cd001792ef1"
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

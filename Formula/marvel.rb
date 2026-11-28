class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261128.171247.6cfb796"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-171247-6cfb796/marvel-darwin-arm64"
    sha256 "196f0628dbe4e801b9b4b1107270358bb8c4fbeb9e21cbe05f7a0c4b7a1b37e8"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-171247-6cfb796/marvel-darwin-amd64"
    sha256 "9035b136eba30a5a45cebf5a07f2059caf8bb1913930028f4d3b78b9a1f1aada"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-171247-6cfb796/marvel-linux-arm64"
    sha256 "16005260db8ff370de7395ea1bacc1c968abadf178e54fa1524c4296aa5503f9"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-171247-6cfb796/marvel-linux-amd64"
    sha256 "21f07e8df7553af02cc14cd0ca50eab061725f758ce7c5712066d5b54d3f0844"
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

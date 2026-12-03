class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261203.233813.7a23624"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261203-233813-7a23624/marvel-darwin-arm64"
    sha256 "3d31015137d3b079966cd2f0ffdad6c925b37630aba90f371f3366a83552d2ce"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261203-233813-7a23624/marvel-darwin-amd64"
    sha256 "0b1c065c0e9e5bccdc7f783f1e8f50ecc19b8ff614788e8b69203e05460c2deb"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261203-233813-7a23624/marvel-linux-arm64"
    sha256 "daaaee1389adc935f9f155499311aa27495ae7e38671ece956db299df23c758e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261203-233813-7a23624/marvel-linux-amd64"
    sha256 "9d391004fb79184b198d5d4a13ebd111bd942f7782749d66f6eddf0aadfff55a"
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

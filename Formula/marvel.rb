class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.074923.b0d9c62"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-074923-b0d9c62/marvel-darwin-arm64"
    sha256 "9320357425ca123ee2888477142179ceb54b76ce4b983f054d9203f6b7dd4246"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-074923-b0d9c62/marvel-darwin-amd64"
    sha256 "3f3e4d79be8c9c0283699574de829cad5cd18bb8fc029459f96816e0bcace938"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-074923-b0d9c62/marvel-linux-arm64"
    sha256 "22eaaa2172928725cb35a5f7f3ca7ea0d5affaca3e330917622939a616b87e07"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-074923-b0d9c62/marvel-linux-amd64"
    sha256 "664465ea9890396643fe8e5bebbd03624c5074f11f11b616127630bbe318e7c9"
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

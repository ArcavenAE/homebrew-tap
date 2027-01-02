class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.082320.d95a7e5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-082320-d95a7e5/marvel-darwin-arm64"
    sha256 "8f198ebcc1199cabc7b2bdad673a43e64052ce34603b00c03ce0efa99e9c4579"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-082320-d95a7e5/marvel-darwin-amd64"
    sha256 "c5f935386c6a715006601506f318f7c7f4eb6b9eec6431bcf8e4ab2b6b7ee978"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-082320-d95a7e5/marvel-linux-arm64"
    sha256 "588ee46c2fce5494f79cc3c4a0c169ef8b97c81dc63f4d97de245a1066aacec9"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-082320-d95a7e5/marvel-linux-amd64"
    sha256 "67101f3388c3bf80492768464a2659ebcca734d5e3fbf8153646df7cff73035b"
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

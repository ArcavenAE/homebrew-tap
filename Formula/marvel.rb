class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.145301.75cb3e1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-145301-75cb3e1/marvel-darwin-arm64"
    sha256 "770913ae697af9bbce376b1cdad8f0ed142795514f1035de4d31f4b67788cb5e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-145301-75cb3e1/marvel-darwin-amd64"
    sha256 "2cc8fb951d962017dbf804526c7b0e71e8abf15a81abb4222735385bfd9f71e1"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-145301-75cb3e1/marvel-linux-arm64"
    sha256 "0bf959b2b2066fb50c6a1719690fe52ccc9b1a6701f16d750cc658c24d1b0f5d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-145301-75cb3e1/marvel-linux-amd64"
    sha256 "e860340540f9a103fa9f4a5e50be9c72c2947b6944ff29d0d1dd93c820dbab9d"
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

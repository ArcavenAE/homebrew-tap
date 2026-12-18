class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.210306.95bb9e9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-210306-95bb9e9/marvel-darwin-arm64"
    sha256 "4c8bf8b5a2b4d77e5b1911da8dee6660cca734e126c77311bc29e00100bafb5f"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-210306-95bb9e9/marvel-darwin-amd64"
    sha256 "254de5ec42bd5d0520f0f2d6a51930a9857ae83fc58e627ca3f3a3bf48a97dd8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-210306-95bb9e9/marvel-linux-arm64"
    sha256 "73813829d8d9f64a02c68de68aeb1bb407e6999b72f6e964d23e62f4e00bf306"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-210306-95bb9e9/marvel-linux-amd64"
    sha256 "3e0bdbe8ec01d4d3991386c41ebb2d1c98b13603f0ed01c9d94cf26394c8c82e"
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

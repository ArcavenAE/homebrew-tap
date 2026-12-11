class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.041315.675e781"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-041315-675e781/marvel-darwin-arm64"
    sha256 "be3f2cf952d462521c6f4d0574f4316db944a83eca0f3b18f583394d98d6b21a"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-041315-675e781/marvel-darwin-amd64"
    sha256 "1cad3c44cfd76db5454ac0cd5ec03d75fbcd5e7541fa554e7063efbbb7790680"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-041315-675e781/marvel-linux-arm64"
    sha256 "6eb34afcaff0b8d4e403bff97965c869266cf772dd82f0151ddaeec3a650fb83"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-041315-675e781/marvel-linux-amd64"
    sha256 "b5a3a578a6122f987dbbcd71dd90a7a209eee83d3cf27cadf4be589ae9329935"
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

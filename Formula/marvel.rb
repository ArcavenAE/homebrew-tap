class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.022854.dd3e957"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-022854-dd3e957/marvel-darwin-arm64"
    sha256 "2584ed5f770f91a4b5e150e32adf2f4a17c0783a7eeeb4372ce4577756c7cc23"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-022854-dd3e957/marvel-darwin-amd64"
    sha256 "62ca0af87970a7c1b7f0e3e8d6ba1b854b652241640ab94357af5279ff82dfc3"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-022854-dd3e957/marvel-linux-arm64"
    sha256 "7ccd79d75203714da2fa4402d96bb33a2e3a0152118dc5eb2927272ee72b0176"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-022854-dd3e957/marvel-linux-amd64"
    sha256 "3e37d4aea163dae3c2c359df8a12bd90b04d6313f54a2c9d71c0a9057c136283"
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

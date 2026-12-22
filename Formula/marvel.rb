class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261222.231940.12d8e61"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261222-231940-12d8e61/marvel-darwin-arm64"
    sha256 "68ed7adfa4ad2cb52a80879cb8cdb9cdf2deb11352e89ceb42a26b2745e04b04"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261222-231940-12d8e61/marvel-darwin-amd64"
    sha256 "4a88a14b2a0e988b09c5a9a9c22655e6ac99d3830f3c4ce2bbd8fef7eef8ac3f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261222-231940-12d8e61/marvel-linux-arm64"
    sha256 "4e5efb1883cce05603b45b9d7a69ef6f36076438493f53b3f695f953f7e9e420"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261222-231940-12d8e61/marvel-linux-amd64"
    sha256 "661b782dfcaa0640c30a5664a7fc2632b642dd5d98504f2d5a549732e63957f0"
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

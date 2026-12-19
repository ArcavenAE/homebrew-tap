class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261219.015745.208b663"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-015745-208b663/marvel-darwin-arm64"
    sha256 "2ff023220b4fa04c626737b2ae5697af3296b1be58b3c87d61bc59196df616ec"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-015745-208b663/marvel-darwin-amd64"
    sha256 "87862ec5f2b27fddd1d4c8acb36344a2c59916347ffe8d193043d21d2a0dcfee"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-015745-208b663/marvel-linux-arm64"
    sha256 "684f1ff332564a8da115032fce51fe05c9d0b7ee1a3869ce7f122a430bf62298"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261219-015745-208b663/marvel-linux-amd64"
    sha256 "9aa6e48001499c5a364c3a33a649e7788d89884ee14c17b557d2e4ec07645d79"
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

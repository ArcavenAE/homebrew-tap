class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.201231.2767e79"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-201231-2767e79/marvel-darwin-arm64"
    sha256 "eda78252d7f8a847ff3bcc27ea8251596d52172422ce77cb989c07fa1dbc08fb"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-201231-2767e79/marvel-darwin-amd64"
    sha256 "a069144dea3a3dc1475f6833b5477ae5f452f5b7e5cf92484920cb7321023342"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-201231-2767e79/marvel-linux-arm64"
    sha256 "4de0fac847b519528c94ef5defe9ae5a7fa8ef0b85705a1b938e62c0449b9f7b"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-201231-2767e79/marvel-linux-amd64"
    sha256 "f6e2b8d9c89f74ec875fe06da5bd2a45e053e55d7fa2fa5b051623ea5d2ffff0"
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

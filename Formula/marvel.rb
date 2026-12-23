class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.025854.c81b07a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-025854-c81b07a/marvel-darwin-arm64"
    sha256 "3effcd0d77f8bfc625464a32790b3cbd0b02ff5c0a6e2d4791ae0020a6a84879"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-025854-c81b07a/marvel-darwin-amd64"
    sha256 "fa7b0ff19c94c38bf5fa0822a2a3171e65f9696a906c017b1cc16466613c1926"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-025854-c81b07a/marvel-linux-arm64"
    sha256 "8e0152052866c3b7c3c6406af8c19184edca0fb0eb4bf87aa162e8054be1cb68"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-025854-c81b07a/marvel-linux-amd64"
    sha256 "dbee4bfc7614716cc7811975c2f163ce2529cd21e13342af869570ba027d5729"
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

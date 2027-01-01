class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.192757.98875c6"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-192757-98875c6/marvel-darwin-arm64"
    sha256 "5d93d373055ea00994eda6b299fcc9ac795dc9957a5444b5ecbb08e328828ffe"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-192757-98875c6/marvel-darwin-amd64"
    sha256 "62f23a5431ad64aef37edfe9f7c6830c13f60abd4e7b2e23e0002dd759f937e6"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-192757-98875c6/marvel-linux-arm64"
    sha256 "a81324be7d4f300ce17239bedd25a7d140da7a94752ab130d0affd5d7142a65a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-192757-98875c6/marvel-linux-amd64"
    sha256 "dcd7f1c8bd62e9cb645bbd3d2567b9a91a7ed9dcb3b6201d593ca44042435d11"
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

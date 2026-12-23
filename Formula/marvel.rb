class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.102644.d05b0dc"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-102644-d05b0dc/marvel-darwin-arm64"
    sha256 "7c9d4db7eb510886bf2da12cfd6f84608a587e64a4d8156172d849ee3a79612a"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-102644-d05b0dc/marvel-darwin-amd64"
    sha256 "f7171dd8723bb85e441fa9e6e4e328cb0003d4053a7124d170e32403194330d4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-102644-d05b0dc/marvel-linux-arm64"
    sha256 "fccfa6d30909ae7e1707aee55cefeffe6863bf495141594748a223bb62c1942f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-102644-d05b0dc/marvel-linux-amd64"
    sha256 "de3731b489b9d87c76aae59808844c3fff025edbd6cf4b44e60bf6d04ab0f78d"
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

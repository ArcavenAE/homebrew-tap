class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.090308.e12fcf4"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-090308-e12fcf4/marvel-darwin-arm64"
    sha256 "ec732897060ea27c2111fac9bc293ca602260eba7fe0edc0299934aa1f4bd9a9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-090308-e12fcf4/marvel-darwin-amd64"
    sha256 "7ac293dc51c0c3884db91e2433c327f106f9fbb78f4ebcffa3fe42fd0bcc9e81"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-090308-e12fcf4/marvel-linux-arm64"
    sha256 "1bcb7ba75f800de8e508659bb190051251352ea644fdee1c7baa675a05e65aff"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-090308-e12fcf4/marvel-linux-amd64"
    sha256 "3c85649077c0dd446765419b14c9974bfa21bda9a4ab1afa63962325d5e8565f"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.052643.11caa36"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-052643-11caa36/marvel-darwin-arm64"
    sha256 "9a7eacf3e089c5bf8d55f049a91fba605ab6045ac62e47519b8a22e5a47c2572"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-052643-11caa36/marvel-darwin-amd64"
    sha256 "49ad6eec36876ffc7bd90f12accb8652b4ca0a6b67a46358bf01a3c1f7252d7a"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-052643-11caa36/marvel-linux-arm64"
    sha256 "aa602d6089453b61bfc90343dfc4c80e22d004240c5b5c726e79edebc2d73017"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-052643-11caa36/marvel-linux-amd64"
    sha256 "9f11fc704a9658d520a9b6907eaf78fef4583554ce59e115229d0afc5a46ca09"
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

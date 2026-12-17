class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261216.235556.86c9a22"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-235556-86c9a22/marvel-darwin-arm64"
    sha256 "dc96592875729a686da932a9644fbe60ca84368ca16ae6cd0763470a551b7cac"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-235556-86c9a22/marvel-darwin-amd64"
    sha256 "fd4045d69f232eff3cb06a3bdb271e44df6efc1dc4774eb4fc10197cf34dbafe"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-235556-86c9a22/marvel-linux-arm64"
    sha256 "246588955e6bbd8a36014d90f34d35c0a78ba02d0222b0ec52ec1bbe296af908"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261216-235556-86c9a22/marvel-linux-amd64"
    sha256 "29fe8df2abe58540d431710366c19ef8508e68dec56ce51d1780a028efc05d21"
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

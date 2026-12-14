class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261214.131110.4959c0b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-131110-4959c0b/marvel-darwin-arm64"
    sha256 "4c117aba7d469716fca2da983b7107a71ca117e0583726b3495ad3c53927c67c"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-131110-4959c0b/marvel-darwin-amd64"
    sha256 "5f862a57fbad9a05950822f444f0f2af9e1ef2b7f43c5b917f832af71c13c4b0"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-131110-4959c0b/marvel-linux-arm64"
    sha256 "a22e2994e04f6dd7acfa36a2bce1fdfc6e2e8f022da9c7116c34892af47e3f75"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-131110-4959c0b/marvel-linux-amd64"
    sha256 "6f8b1eb8ce933a93ed91a5d49ebb3518f88210a1d199d057b5fb91d65d3719ab"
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

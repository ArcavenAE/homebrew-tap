class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.204505.8eebf5e"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-204505-8eebf5e/marvel-darwin-arm64"
    sha256 "fca8cab7d73a5ac31a160e5cb7a638a8fb5d564f9bded28d8c449f970deab3bf"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-204505-8eebf5e/marvel-darwin-amd64"
    sha256 "bbf75dde5adaeb5acdd308ec5a29fc248348ff4aac1f4af315b9fdcf1b1efdaa"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-204505-8eebf5e/marvel-linux-arm64"
    sha256 "9b4b6e91c97e034e0eb37ae100a94f1ce8b45b822699606e87e0554af6f0a2c6"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-204505-8eebf5e/marvel-linux-amd64"
    sha256 "f865a1363061ac4a213cfe899aab1401e62faaf48f886b8f3e0f38b45fb8b25e"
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

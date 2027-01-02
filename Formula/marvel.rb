class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.042328.738df82"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-042328-738df82/marvel-darwin-arm64"
    sha256 "9fd33010927af74cab2a37e0045b705d99413a0592258326489e821e89c9a362"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-042328-738df82/marvel-darwin-amd64"
    sha256 "1b167e2bc81fbfe5613ddd69f3168a5f9b1b9786d278b7312cd8ef534d20de6e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-042328-738df82/marvel-linux-arm64"
    sha256 "585d5d03f991efbc75e7c9354835df3127d9d3b78143980315acd1b8b1b400e0"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-042328-738df82/marvel-linux-amd64"
    sha256 "e26a5ba1cc2b31afaeea28ca94d57e74298e3c8234fa98381e7a1299735187aa"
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

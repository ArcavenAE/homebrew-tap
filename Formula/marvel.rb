class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.100943.3c83a4e"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-100943-3c83a4e/marvel-darwin-arm64"
    sha256 "5cc36d04b979eb8365ec92e0aed57a749ceb63ec0e0a3632ac723bf36ca7ee4b"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-100943-3c83a4e/marvel-darwin-amd64"
    sha256 "e1fd4363c2140ed6cad319a397542e84da97b273ffdc767e06aa9e09fd0ba1f7"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-100943-3c83a4e/marvel-linux-arm64"
    sha256 "0ab75456c69005cd73803012f547b2b7de7840077b623e1a46d1368e110601f8"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-100943-3c83a4e/marvel-linux-amd64"
    sha256 "c88d9998be468afe1f91365187122bd1c45ffb4934878faedc40df28965b5b52"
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

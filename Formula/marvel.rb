class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261203.163428.e6233a2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261203-163428-e6233a2/marvel-darwin-arm64"
    sha256 "cff2cd9102e1f7d2a36f22d6eb54779ebed331cfd49824b6fdfc577f0abf2fa7"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261203-163428-e6233a2/marvel-darwin-amd64"
    sha256 "c0accea0bb3244d99536300020783492b3bf5eba3e5b4cea29ba6f5ad85adccf"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261203-163428-e6233a2/marvel-linux-arm64"
    sha256 "68649b5dfba0342ef386ef631895a47719ceffd84d12c08064c6677b2eef4b2f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261203-163428-e6233a2/marvel-linux-amd64"
    sha256 "0562040795d59e775be9de1a3bf8311d62dc5a64e8ea0ec9082f790edab68186"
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

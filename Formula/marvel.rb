class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.111558.d2dd887"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-111558-d2dd887/marvel-darwin-arm64"
    sha256 "c43b5cfd4fb9a51acc261f45474012476e4188f47bc780956619f8183b56afe4"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-111558-d2dd887/marvel-darwin-amd64"
    sha256 "f74e7c90391ee36c5c52afbf6f434f2033e3ff52e0cf3962ac8aa2269f8baf74"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-111558-d2dd887/marvel-linux-arm64"
    sha256 "d7cc3a7542caad3eedf7a9ef752565442faee4fc27bcc465dc339c44df83ba73"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-111558-d2dd887/marvel-linux-amd64"
    sha256 "e751c623e4143fbe46bdd408dabf62761a98b8e42837402bde7ac0dc3a1620bf"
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

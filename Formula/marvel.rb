class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.094229.6e43fe8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-094229-6e43fe8/marvel-darwin-arm64"
    sha256 "a0679924ff325f62257976efa222f058b135895280ea023da69be5bc6c7c33a6"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-094229-6e43fe8/marvel-darwin-amd64"
    sha256 "41c93dafde7a7d48f0f535cac26c3d9ece14deb4fe6d42aefedd1ba8ada1e794"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-094229-6e43fe8/marvel-linux-arm64"
    sha256 "3242631cc6e0619de3844a06b797120887bbd49183fbf5fa40d339353f27389e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-094229-6e43fe8/marvel-linux-amd64"
    sha256 "73f17936812f83077f45c4cc3c31a8b2ea629e424e8f3f91d7091206c104e786"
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

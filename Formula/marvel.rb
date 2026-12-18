class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.121156.5945457"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-121156-5945457/marvel-darwin-arm64"
    sha256 "7ff9301a86abee74f9b24064a1cd01792d22a8766352d8cba0b9291bce4b18e8"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-121156-5945457/marvel-darwin-amd64"
    sha256 "d50073baee605d3f9c34ce5dd0d2193066143fce20088a210a2141b06bd545e0"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-121156-5945457/marvel-linux-arm64"
    sha256 "7a8d637ceaeb327f45ee72cd2255b7092837deefd752530c99eca1ffb5d0a371"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-121156-5945457/marvel-linux-amd64"
    sha256 "eafed5719018abcf5ff0c8a72908d1fdf94f3b6547e13f02caebe3f0cb597e9d"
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

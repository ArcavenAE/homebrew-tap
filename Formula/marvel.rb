class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261128.172122.6bcedac"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-172122-6bcedac/marvel-darwin-arm64"
    sha256 "ef61a3285151da65d67ebf367a77b9c3a2d27f18a8b3eafb5ebff1cc468c28bf"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-172122-6bcedac/marvel-darwin-amd64"
    sha256 "2c8ff82a6925ad56021edadbfef49e758dad43465d60031f0dbf59071bd1bba8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-172122-6bcedac/marvel-linux-arm64"
    sha256 "65d61199f2651bf71a6aac9628d1fe965e810d7ecfab3c636d01f7fc39fc342f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-172122-6bcedac/marvel-linux-amd64"
    sha256 "b29196583694968006595f38b9f8c3c0e42be62dbe5436fcfef34b0bdf54a4a0"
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

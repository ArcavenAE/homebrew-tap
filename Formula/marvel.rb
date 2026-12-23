class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.065334.55196b9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-065334-55196b9/marvel-darwin-arm64"
    sha256 "5524c47f7c3eb90fa0fb6a07631c5db136a0825695d65f0544d7ceb1bb05a4e4"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-065334-55196b9/marvel-darwin-amd64"
    sha256 "7f09118a38a413093bc2410dafd7fc9cf8bc516ea3618bffb417995aa2a8bdb4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-065334-55196b9/marvel-linux-arm64"
    sha256 "e0b3b3a782d651ad7a9e164270a04ff724336f9336d62cf9bb9d4d08dd764e6c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-065334-55196b9/marvel-linux-amd64"
    sha256 "b7c170f3e7dce62936f4c86c2aff25049975a451e8a68048579e71a4ea6def3c"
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

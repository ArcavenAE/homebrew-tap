class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.222026.4414b66"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-222026-4414b66/marvel-darwin-arm64"
    sha256 "32f8e8b127f0796244ad224a51320a7fe60b0963cf421a7f46bad78da44f41c5"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-222026-4414b66/marvel-darwin-amd64"
    sha256 "cc31d249077b05daddeae0f599a778ebf0b743e581934bf2049d8497bebf33dd"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-222026-4414b66/marvel-linux-arm64"
    sha256 "009ea8a006f2dd4d79fc79feed80a6b3de23ca3b7aeb409c28550be20df3bd89"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-222026-4414b66/marvel-linux-amd64"
    sha256 "4f4c5ee5ce489a2bd3e485a8be33a1f6b040f2508a5872071ef9f6a30c90a797"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.130845.27a4305"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-130845-27a4305/marvel-darwin-arm64"
    sha256 "63a63f31672dd57c58c4865754c4cbaaf9d328cddb0c60c9e3981b76d444b861"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-130845-27a4305/marvel-darwin-amd64"
    sha256 "48f56992ff7b5075a439790bd10d376b846689094dbf3188a694b6176996b3b6"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-130845-27a4305/marvel-linux-arm64"
    sha256 "e5dd1778475267a5dade4c6800705e3db85d67e53e572af51f90994df7a759cf"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-130845-27a4305/marvel-linux-amd64"
    sha256 "28c2264a05c5a2981cecd6c8face33345990e1177518ccc695905a6afa019e89"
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

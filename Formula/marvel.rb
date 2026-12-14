class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261214.193536.dff8ddb"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-193536-dff8ddb/marvel-darwin-arm64"
    sha256 "b065907cc2bb01407a2db415e148be88d2bcbdd58d9dfd41c53dc2a39641288e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-193536-dff8ddb/marvel-darwin-amd64"
    sha256 "60db73e6000d65d1aaf63a809ad58128abecb43c7d7422084d69b303f326c912"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-193536-dff8ddb/marvel-linux-arm64"
    sha256 "5189b5188f0dce8771f40d5fbf57d0f7f16a3f4cb54a85daa2c3ded309a9e3ca"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-193536-dff8ddb/marvel-linux-amd64"
    sha256 "f952894bda4214f81bd9bff386f03fcd9cd7864f2f8d08cc11514d402b9e9b94"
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

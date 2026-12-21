class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261221.100322.85ab1e6"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-100322-85ab1e6/marvel-darwin-arm64"
    sha256 "548a393d868d867df4ca5e86795dd42ec6ddc023d11add19087d07502528d26e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-100322-85ab1e6/marvel-darwin-amd64"
    sha256 "521e365d6476916ba7c9c1ef5339904b3953c08323721ee0cbd75d30c810146e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-100322-85ab1e6/marvel-linux-arm64"
    sha256 "7d0b1c699c4269ab5c88ce6e9d4f35ff4cf501796d431209a1081d31e532c62e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261221-100322-85ab1e6/marvel-linux-amd64"
    sha256 "e96be992a2ef549cfecc91646e79ab26b9b0738e61059661ccec8902df73e965"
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

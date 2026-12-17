class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.040059.1c4b4d2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-040059-1c4b4d2/marvel-darwin-arm64"
    sha256 "c7c9bb27c56e789abca4ea445b2f14e0984fa2a242f757790f5071f30a3f070e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-040059-1c4b4d2/marvel-darwin-amd64"
    sha256 "01c900526d28ca2915ef251be0fa3fcafe32b7be9192fbb865bc71509a2b80e7"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-040059-1c4b4d2/marvel-linux-arm64"
    sha256 "5367a9f91bec96dc0f654775ccf2c4eb6bfa9f67dd9011b270c15cebe3ad3902"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-040059-1c4b4d2/marvel-linux-amd64"
    sha256 "199f86759d5cf3fc78906932f6417352415606291b2ec71699f263655cafa5ef"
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

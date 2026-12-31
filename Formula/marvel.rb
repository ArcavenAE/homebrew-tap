class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.171227.852751d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-171227-852751d/marvel-darwin-arm64"
    sha256 "4cb55fdddaf585eb403b3be1ca0951a50c12a71582285a2047c0b648f79e7309"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-171227-852751d/marvel-darwin-amd64"
    sha256 "ec899af18a15efd31d885149afc1659a827b2130d81dd31358003edf89cf905f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-171227-852751d/marvel-linux-arm64"
    sha256 "bf69904b4a1a57406a743fe41f157ddc2910bf0e02bd6130ab146df253322f0d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-171227-852751d/marvel-linux-amd64"
    sha256 "d32090987e763c82fda3a28945cc979e5d11d8d129451b517fc2c2d72bc76ffa"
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

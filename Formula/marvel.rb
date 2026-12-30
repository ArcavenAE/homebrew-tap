class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.071628.d294a05"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-071628-d294a05/marvel-darwin-arm64"
    sha256 "88e7f488d23f5ebe856246077e42788862be826e29486e521d1ef54a2b34a149"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-071628-d294a05/marvel-darwin-amd64"
    sha256 "583eddd9250f8263751c96b1c40ff7cc34124c4de747a53e48289054481c6a4e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-071628-d294a05/marvel-linux-arm64"
    sha256 "0ad9aedde52d8506e649c88d4bb5538ad00082b4cd28a5f41c3d91f6740058b0"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-071628-d294a05/marvel-linux-amd64"
    sha256 "2b879115c5c7da117986faa2a4399163ab468de1fd11184d45dd04759909d510"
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

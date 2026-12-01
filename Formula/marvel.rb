class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.053814.50515c5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-053814-50515c5/marvel-darwin-arm64"
    sha256 "769a6e1ffec1dd11f2d62ebdda2485b73acc7cf23ac0aefb27d3c8f777c6cf15"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-053814-50515c5/marvel-darwin-amd64"
    sha256 "42304224872f9d81805289596b353c35e95ae2ca4f84106528d0750f8ed6f4f5"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-053814-50515c5/marvel-linux-arm64"
    sha256 "75ad4b6859ede8ee0d16d39390c0ef7d9862737682208b5336c2715095697218"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-053814-50515c5/marvel-linux-amd64"
    sha256 "b9974925815c9063293fc90a045ee8f9d652a6a50b1b4c4f30d04034a6f873a1"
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

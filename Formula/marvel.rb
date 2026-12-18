class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.020439.7a18bca"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-020439-7a18bca/marvel-darwin-arm64"
    sha256 "72e8d339f62cabb71db195ee21496a34638e2e40ee9d5ba2011daf79a3ad86e0"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-020439-7a18bca/marvel-darwin-amd64"
    sha256 "ba25e5ab4bd20fa32ab25d5ec799a663e3577ebef3923c923f97946f7ae1cc2b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-020439-7a18bca/marvel-linux-arm64"
    sha256 "24ecd40d6cb7b663b3bddd053f74c680619c1113cdd58470ce556903ab4decb4"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-020439-7a18bca/marvel-linux-amd64"
    sha256 "dfe865eb36fc37ceab74ccf6c54ced8fb1592e1afa39bbdbd2669f237a0b9b92"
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

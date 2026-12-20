class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261220.005723.f1993d0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261220-005723-f1993d0/marvel-darwin-arm64"
    sha256 "f8500f6b1f71da41a3761733cc23cec62c84a23936629a03b28755f0d2e78990"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261220-005723-f1993d0/marvel-darwin-amd64"
    sha256 "a8524deb38e680bed1b3366e23fdb97be63f2bfbda7245ebe05d23314e4655cb"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261220-005723-f1993d0/marvel-linux-arm64"
    sha256 "c89a7b4c17ea0edd224bac782cbad505b8796ffd51a61a8042374c96323359bb"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261220-005723-f1993d0/marvel-linux-amd64"
    sha256 "4031e120ed9cc47e3a6c456a1ead63d206b0c865e581967b0c38f453a96bf872"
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

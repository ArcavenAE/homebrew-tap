class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.163506.382c0d8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-163506-382c0d8/marvel-darwin-arm64"
    sha256 "e1fde291ba0dd9ce5a53148153dd00ff65d893e059954d13eedf5b94f6d92401"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-163506-382c0d8/marvel-darwin-amd64"
    sha256 "a3749728d067085730a67793e3c253fdaad825faf74f48f441ed7c4ca591a2b9"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-163506-382c0d8/marvel-linux-arm64"
    sha256 "1eff1e56524d501ef68d23bf7817bf79b650605e58262b56747b881261a01d3c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-163506-382c0d8/marvel-linux-amd64"
    sha256 "7c418153cb492e3f14641791c9d4788be46d500f8de176319d39c0dedc15f1cb"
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

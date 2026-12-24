class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261224.014439.6ce66d1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-014439-6ce66d1/marvel-darwin-arm64"
    sha256 "cd99fb44f681dc229aaff91ad1dfa11bd425daa409b7f361c868b9901731ad00"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-014439-6ce66d1/marvel-darwin-amd64"
    sha256 "8de33f80d4d2ff45944399fd208f36c1811f953e73537c892d7a871b100b89c3"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-014439-6ce66d1/marvel-linux-arm64"
    sha256 "9a1fda7760989d3b236b7101e37cfaf2996fe1074ddf177fd621aba09e84b118"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261224-014439-6ce66d1/marvel-linux-amd64"
    sha256 "c83743dc464dd165d59943e5b39d0c0e2a4545e170afe600e9cae5315a1887bb"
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

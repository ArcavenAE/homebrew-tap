class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.080035.1322610"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-080035-1322610/marvel-darwin-arm64"
    sha256 "fd101b7802dd6a85240b3a790263e0e1fc2d0cee5182b34bc56526453ee1da35"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-080035-1322610/marvel-darwin-amd64"
    sha256 "0a56b4df3d890c89724aee82a97fd4d47609104beed09b6591e90ac1d25fa2e5"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-080035-1322610/marvel-linux-arm64"
    sha256 "5979805d80be23298c8029e373bc42b2086e87ad962a7ab1e724b4bcfdd43d5d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-080035-1322610/marvel-linux-amd64"
    sha256 "a11123e16c715f966d20662517fab410e23a346c581af15abbf437f65a7da807"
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

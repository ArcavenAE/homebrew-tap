class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.233432.279102b"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-233432-279102b/marvel-darwin-arm64"
    sha256 "2abee0e13920077d90fb2c6ec230830d04f7e4a255f67160afc40b381bc8321b"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-233432-279102b/marvel-darwin-amd64"
    sha256 "6ca4466c503675f8d0840334b419c727944b9ac98be945976982cd2eb26723d7"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-233432-279102b/marvel-linux-arm64"
    sha256 "38c258bd15d076d21bb389605f3aab9a034a1fd4718f949d1e5a5e2168591ea4"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-233432-279102b/marvel-linux-amd64"
    sha256 "c743990aa7065e492a7c2eb63a920dac406b8517d03676568a7a89fe67437d2d"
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

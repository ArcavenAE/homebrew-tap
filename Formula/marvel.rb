class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261130.001950.536322d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-001950-536322d/marvel-darwin-arm64"
    sha256 "353bfd2a1c097fe79288784a76e63781be31ace8ae6b24ce8c726a110b27e992"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-001950-536322d/marvel-darwin-amd64"
    sha256 "0a95dd88ed97559d2748a3f3f2a4108882b3702f32898a72db81f18983ff4421"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-001950-536322d/marvel-linux-arm64"
    sha256 "d2f9900106ff4bf2d656a5f87482bd11b8e8d109126dd3799989691f51564ef7"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-001950-536322d/marvel-linux-amd64"
    sha256 "062cea27579b3086452d2aa121b93cdbf9545aa14e19124a698e8148a958365e"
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

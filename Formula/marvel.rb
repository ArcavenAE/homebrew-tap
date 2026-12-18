class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.172834.1e3b15c"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-172834-1e3b15c/marvel-darwin-arm64"
    sha256 "e8dc68cd3ed29a4872b7a764195cdec53eb4c4a83e31fd72b899d6b6fbe9a339"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-172834-1e3b15c/marvel-darwin-amd64"
    sha256 "388b51121aabf3232a3744655cb03f985dd5e99a9a7610d39d72bd8ea7f02577"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-172834-1e3b15c/marvel-linux-arm64"
    sha256 "39eb74309dac6c5ad0c3759d8fd268a290a53ac0eba248e0a9720e048cab9399"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-172834-1e3b15c/marvel-linux-amd64"
    sha256 "eeff7227770b2bcf8d6d051fdfd783161200f1770b87884c064eecfe2e8a3d54"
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

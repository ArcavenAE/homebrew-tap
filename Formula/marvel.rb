class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261129.085748.b5560a7"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-085748-b5560a7/marvel-darwin-arm64"
    sha256 "ce8a7ba0e691e7612d0216c84afe5d98a48014e40afc6d9a11c51139b8ff9e15"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-085748-b5560a7/marvel-darwin-amd64"
    sha256 "acac389b6fe08e76e5c2503ce3847789f6f82cf23969cc42aa677c6b1cc9fe00"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-085748-b5560a7/marvel-linux-arm64"
    sha256 "3fd9e36e1eeb00f7e51e71e39b5bf861c0f450c718a913f166f2a419a0a949c9"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-085748-b5560a7/marvel-linux-amd64"
    sha256 "c627773a99d2727ca82be54a0f50e324928413362354d659693d271e4fcd764a"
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

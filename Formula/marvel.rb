class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.223334.46a1aa0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-223334-46a1aa0/marvel-darwin-arm64"
    sha256 "a56712b8df1995898b5ee06de6205595beae49c129d4ac97585328b20846af32"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-223334-46a1aa0/marvel-darwin-amd64"
    sha256 "fbfc9cf27b51b22abf8ee6a5f246d8bbd6b60c1d5960d94e89cee9d68cd2a56d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-223334-46a1aa0/marvel-linux-arm64"
    sha256 "849f7ae0cf8677dc451fdb0dbc23f727743d4dbb0b4aa63328e2bff40141c5ee"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-223334-46a1aa0/marvel-linux-amd64"
    sha256 "7882f7252760ce51584640f71a326104f50f3265fbda3f67ae93ac122c89a844"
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

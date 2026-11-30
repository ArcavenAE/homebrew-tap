class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261130.034134.dd45403"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-034134-dd45403/marvel-darwin-arm64"
    sha256 "78062792740f93c9b909ed9fbd284dd28ddf93b311e66eeedbfbcc008b413909"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-034134-dd45403/marvel-darwin-amd64"
    sha256 "b3cedc71347c90216ffb7396b12dd6fcfc6acedb42f1da0afc945c2270bfd1f4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-034134-dd45403/marvel-linux-arm64"
    sha256 "394fd52947b4aeebff8c879c00cb20d79d313a6410b1a7e1c56ec9c80199ed46"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-034134-dd45403/marvel-linux-amd64"
    sha256 "410ce0e87e697cfeaff94944e9d92b9187a04e2fba769b97e4cc1c40c6b3b7d6"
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

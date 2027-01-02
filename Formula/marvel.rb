class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.021902.3900fa7"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-021902-3900fa7/marvel-darwin-arm64"
    sha256 "ceaaef7940a263200b0f1560908d6e534f0d1ad59e7efc2c64f659f854294abb"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-021902-3900fa7/marvel-darwin-amd64"
    sha256 "d041a7863ebc8ac44adc815f6fac2cbd2f6d3fdfae4162fa6fd3ab0bf0aecb5d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-021902-3900fa7/marvel-linux-arm64"
    sha256 "1f1531e03499a90a2521f60c7036a238eeea6fcfa91026c38c789a878fd7f899"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-021902-3900fa7/marvel-linux-amd64"
    sha256 "74760d1d2ad3b9de4f32d99301c36971adf6a909e3b8b2f5bec5f9b6c4624a62"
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

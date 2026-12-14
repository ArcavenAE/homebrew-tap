class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261214.152920.43b20f2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-152920-43b20f2/marvel-darwin-arm64"
    sha256 "c34e77f5fa16b2f1bec2617d324f51393dedd218cf7cc01935fe9a63f87461c9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-152920-43b20f2/marvel-darwin-amd64"
    sha256 "6acfe21297f065cd61b9cf44adb42e0c9703addb00f3c8e3183d9854723b17a9"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-152920-43b20f2/marvel-linux-arm64"
    sha256 "9ac3adc66f32dbfae6a9a30db61c813f22ca5305f54ff566d71797d3289aad75"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261214-152920-43b20f2/marvel-linux-amd64"
    sha256 "9e4fd5c1472bae886a1543a175cc7f229cc825a3463746454649534144ad356d"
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

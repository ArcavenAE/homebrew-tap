class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261210.221852.9f83bb8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-221852-9f83bb8/marvel-darwin-arm64"
    sha256 "199c92f3d7f4abca1173a66fa16ce32462b867a674fc514421919ea3b6847efc"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-221852-9f83bb8/marvel-darwin-amd64"
    sha256 "340f817404f2550dbd574c75ad4ee4936c1a849c5e9ba82b6465f7839201f34b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-221852-9f83bb8/marvel-linux-arm64"
    sha256 "b6d42767337f6e6c8efd155f1eafec2acd9c1acdc01d47c64e47f0a49014a048"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-221852-9f83bb8/marvel-linux-amd64"
    sha256 "03663261aa62d838cd5916fdd97189831044bfff0d661838d4f6d09a4d0a8520"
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

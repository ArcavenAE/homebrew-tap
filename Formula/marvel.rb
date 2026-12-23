class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.184954.b588538"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-184954-b588538/marvel-darwin-arm64"
    sha256 "36303876329140ed54975d660e75011130e7391eeb816d760fefd01402283764"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-184954-b588538/marvel-darwin-amd64"
    sha256 "ec0dae312069f9a23ab0df6ad1e71e51b690f263b5226a8757e146b697d454ba"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-184954-b588538/marvel-linux-arm64"
    sha256 "fbfb4f8f0cb03a1dbd43e5c5b372b07d29038d17d207a7f355f3312ebdf536a7"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-184954-b588538/marvel-linux-amd64"
    sha256 "c9d1a935907337cc1ae261bb28119928ded1917c3c1fcbc8cb4ca4ed1ff8a366"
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

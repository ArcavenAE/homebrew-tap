class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261129.211308.f0b76b0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-211308-f0b76b0/marvel-darwin-arm64"
    sha256 "8d69331b280f85a875680aa90c22356154711b8297c54b01e9081e4e5a7d1e9c"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-211308-f0b76b0/marvel-darwin-amd64"
    sha256 "36302c8cd2ec1d2a8eb7b0b017053aefaa418c43e8447682222a61989dc98d16"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-211308-f0b76b0/marvel-linux-arm64"
    sha256 "d9b73e2f26563920521718a222f3d7942931a1f593b0b7cf1dfb49198fc7303a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261129-211308-f0b76b0/marvel-linux-amd64"
    sha256 "36cab064b3ef4c1d9c5456f18813b4f903df1724d204c7390d7691abd1fb0f32"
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

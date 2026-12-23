class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.115939.b1630c1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-115939-b1630c1/marvel-darwin-arm64"
    sha256 "9ec5c22fb94ea457ab8a0e03057074cfef405001fb0c5275372a0962b6dfc0ff"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-115939-b1630c1/marvel-darwin-amd64"
    sha256 "95dacd07dda684dedd7803c11f684bfb52b22695e9c6cb946b1edbb1ee83d454"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-115939-b1630c1/marvel-linux-arm64"
    sha256 "9733b27fc41f79aa33881d7fd72788d018587e495ba731407d75b982dddaa467"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-115939-b1630c1/marvel-linux-amd64"
    sha256 "413185c4f0fd31fb02c0a678651b1355927419792989fca04e294b026d744a4d"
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

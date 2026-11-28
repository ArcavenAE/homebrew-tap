class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261128.230027.f44b4bb"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-230027-f44b4bb/marvel-darwin-arm64"
    sha256 "3094ec7fae8830eee4e38dca72fa3f9709cae886336ecab2b7633fec834e79d3"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-230027-f44b4bb/marvel-darwin-amd64"
    sha256 "e543efd94a912c89222c8558a9368639f4958250f3b8e9acbbaf7328a943cf1e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-230027-f44b4bb/marvel-linux-arm64"
    sha256 "511dc0fc88cae33b6a1994c3eaa043cfbd5443e9a68ecaa1d274aed0c897d70d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-230027-f44b4bb/marvel-linux-amd64"
    sha256 "647730ca83ea7d3ba68d0c434b78d549bc469d3b6c5f1211b03d82a143f4c495"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.080746.621dfc8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-080746-621dfc8/marvel-darwin-arm64"
    sha256 "3a30c7e3b13860278783472a24b5750977c71b97c260dd783c55e5f2c2c24e4d"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-080746-621dfc8/marvel-darwin-amd64"
    sha256 "defa13da698385fab6c7780c725d3ac26070694df76b6e8340245dcf70995b3f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-080746-621dfc8/marvel-linux-arm64"
    sha256 "86b67f055d58aeee8dfc92d23e31a42c1ba3695c53cd0abd47c53e8c3e011b6d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-080746-621dfc8/marvel-linux-amd64"
    sha256 "eb01e5124008d75d020f97116ac2f82ff6ee105a89bb4366a6506792fb76fb4a"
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

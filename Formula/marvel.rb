class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.081611.7594e41"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-081611-7594e41/marvel-darwin-arm64"
    sha256 "b9886cbe5cc4dd0343288af69c764eebc7f8f88134096cd6eca3656e9abd6507"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-081611-7594e41/marvel-darwin-amd64"
    sha256 "18e634cd93980f43ac33aef77262845b7c730d744b12571385cc29ca89fb2ef8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-081611-7594e41/marvel-linux-arm64"
    sha256 "2f17be92626a9261ae3b16257a8bdb4b59d87f584b52f52b2ac691f2f3316368"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-081611-7594e41/marvel-linux-amd64"
    sha256 "3fbf33df2f075b3623432e3b4b467b9ac150515c697a691748984ef560b64740"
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

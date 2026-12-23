class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.114008.6bce130"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-114008-6bce130/marvel-darwin-arm64"
    sha256 "dbc985a5f674ce5a5df3db96914f5b4ebe99fcd5b8ce404f9a002132f5f48ddd"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-114008-6bce130/marvel-darwin-amd64"
    sha256 "813ef165057a6aeaf44c2bc87633eb08085c700464c52419ba5d20be0fff87bc"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-114008-6bce130/marvel-linux-arm64"
    sha256 "4aaa510127f560b2bf43b3336dd14e3e1c47c311a32e4e8527444faa180b4b71"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-114008-6bce130/marvel-linux-amd64"
    sha256 "9324c350fad0255dad69b05de374883a0e8f8be9d472599903f31270efe24a9f"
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

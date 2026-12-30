class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261230.194251.40a810c"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-194251-40a810c/marvel-darwin-arm64"
    sha256 "298da4e5da53b77e4e19d194201f30ba5c1cea4067c6ad2cb20c0f3b8d03786e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-194251-40a810c/marvel-darwin-amd64"
    sha256 "ff2a174458b26584c65271705e4e26762fe108c7aade425afaf7e8d32765a6a4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-194251-40a810c/marvel-linux-arm64"
    sha256 "6bdefbdd62541860ca3b972e837ccda60c1bfa8b18c3541a2f05ea7c4003f497"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261230-194251-40a810c/marvel-linux-amd64"
    sha256 "97673a5999b37e5d75478888cef340133f1f63e7dbe90b42e5eedab61acbb13c"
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

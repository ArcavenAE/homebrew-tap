class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.024151.b4e8da9"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-024151-b4e8da9/marvel-darwin-arm64"
    sha256 "beac2968b3f4ec7384f470400d07a0738526052bccc9b17b8fde230fc635f90a"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-024151-b4e8da9/marvel-darwin-amd64"
    sha256 "224c629bb7c7f1ac2e164a05513cb36a76524bbba4493f60241edd142ddf6597"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-024151-b4e8da9/marvel-linux-arm64"
    sha256 "e9d1e7b086a07119d70449d66873799ea899dfed766b6cdb09aa9edfae26460a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-024151-b4e8da9/marvel-linux-amd64"
    sha256 "ab20d6da69f60266979300c39d84acd36f1aeb343f1d9fc2ec04047046007e8a"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261217.022617.95dcf31"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-022617-95dcf31/marvel-darwin-arm64"
    sha256 "073b024e95144b8d8720f5c48e7bccddb912da0a6fb2b835deffaa2f86d72440"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-022617-95dcf31/marvel-darwin-amd64"
    sha256 "8f4d2af411d028230c51a983904f3dde5c579a873467838a9494b9fb593355b3"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-022617-95dcf31/marvel-linux-arm64"
    sha256 "2f1775fc55dffacd9ac5a72cdd2b12745c60905e8bc3fd1d728f56e9bf858e7a"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261217-022617-95dcf31/marvel-linux-amd64"
    sha256 "b6406b48b03df02ce60b85bad7414647f0e85d62ed7eab5d7d0024817f371759"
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

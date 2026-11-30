class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261130.043244.98aeef4"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-043244-98aeef4/marvel-darwin-arm64"
    sha256 "982f3613eaef2ba9ab17dee9648943dcc8bcb158cd782871fa850daa8412df1a"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-043244-98aeef4/marvel-darwin-amd64"
    sha256 "3c51a885dfe69ef5dd3e50258c113a81e751e0cb709c02246e08bab61dbfae79"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-043244-98aeef4/marvel-linux-arm64"
    sha256 "b38dc60a545efecb88ac575f2a7fd01c10a1d68af9b437f4ec9df9e2d17daf82"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-043244-98aeef4/marvel-linux-amd64"
    sha256 "bc7a1b9faebb4431c2a22f5efa8ca549c1024dd36bd53045598710fc42cc940e"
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

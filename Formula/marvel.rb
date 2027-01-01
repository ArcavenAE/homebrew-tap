class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.082720.aaabc6a"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-082720-aaabc6a/marvel-darwin-arm64"
    sha256 "09f4fdcd05fb8ea50b0a463968b69cae97019c78b7eb06c80d846109a4f049c1"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-082720-aaabc6a/marvel-darwin-amd64"
    sha256 "a90daee9f0c1325fa2a32e91b6c8d24a6baeac6e3c5cc03c7e231197ebaed465"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-082720-aaabc6a/marvel-linux-arm64"
    sha256 "a15b5910983caeb30e907de42baddc2b7bb4082ae0a36b5d679e362264e5d8f1"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-082720-aaabc6a/marvel-linux-amd64"
    sha256 "fb8abdb96e8b80f41bad12b1032859224d3f7e2839f5fec2c8a645d3557b1fc1"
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

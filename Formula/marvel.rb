class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.040015.2d1db69"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-040015-2d1db69/marvel-darwin-arm64"
    sha256 "a120b7486b341681cd5f97f41841a78e612e3491b33c6a46d11d1d18ce827817"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-040015-2d1db69/marvel-darwin-amd64"
    sha256 "54130107de40363b1d2892741b770e7eb0552ca600441b6052041b69eb39edfc"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-040015-2d1db69/marvel-linux-arm64"
    sha256 "7df89b508ccfcfb6f4fb55c7866c342bdcca71d9ef8428481a8e0879ee186198"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-040015-2d1db69/marvel-linux-amd64"
    sha256 "b9dff40414d9c2e222a66c16ec6e5c3a43dfb261901cc8b4f600b41e74c2080f"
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

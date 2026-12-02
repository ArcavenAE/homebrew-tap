class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261202.000203.0363557"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-000203-0363557/marvel-darwin-arm64"
    sha256 "fca7c7a13efddd0f29efc06e2113a8da7eafa42ae92eda241479053bea6d2970"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-000203-0363557/marvel-darwin-amd64"
    sha256 "400afcf2ba3edd1096907f46e859d407733a610559ab457101fa77abcd2cfc0d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-000203-0363557/marvel-linux-arm64"
    sha256 "856ac9f97054c5b30a48d7e97a393279bb9b39dd16b2d3e7fe28dff3bb48d9f7"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-000203-0363557/marvel-linux-amd64"
    sha256 "b145f9ed24edab09a87c043df807cd91908c0e0088acb78b85484c8bbe1cbab7"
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

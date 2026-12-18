class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261218.082545.3a87f63"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-082545-3a87f63/marvel-darwin-arm64"
    sha256 "55b57820b69b4d92a3fbfb5f1bcf6e391e4bb5562b5554fb40efad4d46e806b3"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-082545-3a87f63/marvel-darwin-amd64"
    sha256 "022d2e4f0666e021f4c548d1f347dba55c18d67f9cc6e080ca8910dac6dc8354"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-082545-3a87f63/marvel-linux-arm64"
    sha256 "27f181db143e81a7390ab2c7ce2a772b8961737c7582d8ea6d2bd741e26f5afd"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261218-082545-3a87f63/marvel-linux-amd64"
    sha256 "e960fc0500b397fea4dd81ecf535eeb0c655d3ac84c4f47223300ea2f58b351e"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.075925.07142c5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-075925-07142c5/marvel-darwin-arm64"
    sha256 "f63cd954d5f12a7088b189a33108e8838138b14ef8d37568bd0ae17038cb3aa2"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-075925-07142c5/marvel-darwin-amd64"
    sha256 "fa729fdfd932a4448903a9099944f61eed6d0612e6b2ff07a273e591f9bf41b1"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-075925-07142c5/marvel-linux-arm64"
    sha256 "8255bc1045f2a1296ef1bb892e41cedb2abf6128b4230b2072d7d59e131050aa"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-075925-07142c5/marvel-linux-amd64"
    sha256 "9ad2a155cccdcf3c040ad28f9bfa7d682caacf1af7b6f392b32a830ff4a36b76"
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

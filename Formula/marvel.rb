class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.031852.05eda51"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-031852-05eda51/marvel-darwin-arm64"
    sha256 "bed548df35759e26b0d3528c8563534f1b3faa984be595219aa684e8659f494e"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-031852-05eda51/marvel-darwin-amd64"
    sha256 "efd1fe6834ca9410e0be610935a8a2bb6d12e97947464978e06a01e8140305c8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-031852-05eda51/marvel-linux-arm64"
    sha256 "5313feb1a4cc56d159256fa029f62ef7acad8f00694fa6485f20cc2267d74e6c"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-031852-05eda51/marvel-linux-amd64"
    sha256 "bef8de0ffe54d4dc58b2e1d341138e780fcdaf981da7af9d6a921c52e48130a1"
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

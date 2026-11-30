class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261130.012126.0d8a9eb"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-012126-0d8a9eb/marvel-darwin-arm64"
    sha256 "eccd92aa6de9ae52c3cf1e685bbe4742dc2ff7c28f90dc796880324a07c19a7b"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-012126-0d8a9eb/marvel-darwin-amd64"
    sha256 "982c604e8c09096216da11159376792c1c0ef9bc5eda09b9a74d41c125bca852"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-012126-0d8a9eb/marvel-linux-arm64"
    sha256 "d359ad4176915859b970f1a25dc394d4874171c9bfa996594b245cdf9c0fb5d0"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261130-012126-0d8a9eb/marvel-linux-amd64"
    sha256 "07406226b09ea7ecfdee742202e328d9d6a69c48101aee0893a6b6dbf00b9a45"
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

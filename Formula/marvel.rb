class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.065539.2e4549c"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-065539-2e4549c/marvel-darwin-arm64"
    sha256 "92bbe89fb81985b0d1e1129e598ed47da38d6d2a93e4028c69b21d36526e62a0"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-065539-2e4549c/marvel-darwin-amd64"
    sha256 "3704a8756ff0c394364542b545fd030b1e796fce114a96834c751b112cbea118"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-065539-2e4549c/marvel-linux-arm64"
    sha256 "18c6c2aafc2630c5f1411849b5c8cb224525e01ebcda045fe55b5e1205765d14"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-065539-2e4549c/marvel-linux-amd64"
    sha256 "1cfafe4d9cb3ab1ffde00bf20588b104da96fbb61bf3e2b0fc8b32851929b66e"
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

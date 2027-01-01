class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.093058.ad7f566"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-093058-ad7f566/marvel-darwin-arm64"
    sha256 "438882118b942235417dd17bffdd35cc67641c35f377c8c430b7e9a79e8809f9"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-093058-ad7f566/marvel-darwin-amd64"
    sha256 "439a2f99609008aa7d45b3270c5c044328e2d3f0fe573aea42f80cc4c221a5dc"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-093058-ad7f566/marvel-linux-arm64"
    sha256 "6202ff98cefd8f5ada94cca6ce8ed6b7d9a0957c2e6e70e259b4ce31af4793af"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-093058-ad7f566/marvel-linux-amd64"
    sha256 "d0fb3ad93a49d64f77b30cbc016cbc6b2acf52660ed1f731e1410f296aa97faa"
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

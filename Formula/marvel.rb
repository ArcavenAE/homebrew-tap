class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.061959.70eb6da"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-061959-70eb6da/marvel-darwin-arm64"
    sha256 "47724acf0c0d6feb5642a078fb6e11464381026fd31bb053c5247011adc3b51c"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-061959-70eb6da/marvel-darwin-amd64"
    sha256 "a3350c14ca826e6e237ab069e6e0814fc057a36fac350da3b6b83e355d3ee074"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-061959-70eb6da/marvel-linux-arm64"
    sha256 "a80147fd249b47e2c700455d3af832e3b4f1e72ab294882469bf51ceab638dc4"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-061959-70eb6da/marvel-linux-amd64"
    sha256 "4b8edea473aa2b004025aa9063abffcc6ca4a43cf74458e7336bee4f27488079"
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

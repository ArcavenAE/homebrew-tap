class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.134948.828a13f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-134948-828a13f/marvel-darwin-arm64"
    sha256 "416e0ff3a4a0c290fd3a797591017667fd8f88cad19f36cca62f87a38e37ef29"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-134948-828a13f/marvel-darwin-amd64"
    sha256 "23a4179e3437efb9d4a3e8517b03de0093787bab35e56a57d41e12bfa1b69389"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-134948-828a13f/marvel-linux-arm64"
    sha256 "8e6e69f810241810d42e97148849262e5eab043eee8695c9acc92f9898d065bf"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-134948-828a13f/marvel-linux-amd64"
    sha256 "8060939ef9857a09a857bbb2ced508bea890b3a29ab206a9c733332179cc776d"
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

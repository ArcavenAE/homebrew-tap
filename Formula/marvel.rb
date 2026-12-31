class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.133711.5be63d1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-133711-5be63d1/marvel-darwin-arm64"
    sha256 "d65d95fa4c40d3e26b476628c6caae37b0a554d78dc817d7917f12f90a3e4e8b"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-133711-5be63d1/marvel-darwin-amd64"
    sha256 "b5046001d3b858da8ebea6cefb9f059fbd103181a6672ce3e0872a285b064fb4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-133711-5be63d1/marvel-linux-arm64"
    sha256 "8e5f65303180b9e8df65309c4a823154e4209bb4560d55b915bc929b3fa0ebcd"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-133711-5be63d1/marvel-linux-amd64"
    sha256 "8d38e4134adb7694c535b364cd532cdd5dd8bf451f915f01ad6cfe34f0be57bf"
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

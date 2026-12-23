class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.113246.df5752c"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-113246-df5752c/marvel-darwin-arm64"
    sha256 "e21af39fe44a929ad0578c6b34eb88166de75ddc628da062dd4d30c6ecd33fce"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-113246-df5752c/marvel-darwin-amd64"
    sha256 "36f7cb314eddde2aab6079faa56368e7045e8285ed061d72b44202c59118674f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-113246-df5752c/marvel-linux-arm64"
    sha256 "e1e14b87cfda759cfa7ff02940ea99a4988efb8d9c3ca2506c57cce95e0eeabf"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-113246-df5752c/marvel-linux-amd64"
    sha256 "45f7a5eddf3ac6f0ed2ddc19f12a53bf3a9a4abc2818c9fe38d5aaa808b50da2"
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

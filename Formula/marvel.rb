class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.165701.425e18d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-165701-425e18d/marvel-darwin-arm64"
    sha256 "70def2657655f9ac75f36cc3204143a273bafbe328a29c7229b63844c5eb398a"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-165701-425e18d/marvel-darwin-amd64"
    sha256 "9ab48a21b400011944fc329c42dc58e4d85b94d457141aec3ae87f9cb912cd38"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-165701-425e18d/marvel-linux-arm64"
    sha256 "5e63408224221bb50c22ef82a491a35f7b0369daa92ae6b3dc99e0cd1fc69bc3"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-165701-425e18d/marvel-linux-amd64"
    sha256 "85157fa6172daed67cfa139ef24731625dacfdcc5ae304d9af6349ee66ffc3e7"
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

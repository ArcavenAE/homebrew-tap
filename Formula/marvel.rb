class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261201.232229.aba64d5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-232229-aba64d5/marvel-darwin-arm64"
    sha256 "445779ebd24ff7e1e1116d60c5f645d36a8b80031ec482989de9430f84d93356"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-232229-aba64d5/marvel-darwin-amd64"
    sha256 "50879bfec827dc6382898f91cd94e0f742118220b73a73b2214a6052fc2d4038"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-232229-aba64d5/marvel-linux-arm64"
    sha256 "10bb1e651b70627f2ca89e5589c83be14f819644e37d3b7cee49a0e20af7acf3"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261201-232229-aba64d5/marvel-linux-amd64"
    sha256 "e2de6c0ee4576b2fce86824b18668b8ad21ae752a673fe468fc7339c171180ad"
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

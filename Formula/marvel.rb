class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.051143.58c28de"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-051143-58c28de/marvel-darwin-arm64"
    sha256 "07a55b8eea18ef06efaa5a9004d95a2a0f0d78ff1a50b499d6b4ef6dbb19acda"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-051143-58c28de/marvel-darwin-amd64"
    sha256 "5abc30fa42c188b67ecf0bd097de146d3259f6699aeef7809dd21587709d7030"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-051143-58c28de/marvel-linux-arm64"
    sha256 "f7abe152d8f8f0ed92c34c69108d46a5e4673b531519339425964d613339f355"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-051143-58c28de/marvel-linux-amd64"
    sha256 "00814d2ca1e3f90d3082f84197a37f6e69241c50c7974dd528dd606461b487f6"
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

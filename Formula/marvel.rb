class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.211344.57ee24e"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-211344-57ee24e/marvel-darwin-arm64"
    sha256 "a044ff43c6c35f09862136304a729d31e6868efcc9832ed02a865114003fa5dc"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-211344-57ee24e/marvel-darwin-amd64"
    sha256 "df5ca189cf110d1ac74024895c4c215bcf9531446de9edfb8950347c879b3561"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-211344-57ee24e/marvel-linux-arm64"
    sha256 "1eff7097684d9b5860e6accde799afcb8fa9253654339f4d47e9c078bbd1e62f"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-211344-57ee24e/marvel-linux-amd64"
    sha256 "b93f6a121337dfb1b255dda1365ecdcb6a5cb7ad3aaa5701f03575f27bd0be03"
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

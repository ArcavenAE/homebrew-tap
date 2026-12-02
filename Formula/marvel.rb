class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261202.212012.851620f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-212012-851620f/marvel-darwin-arm64"
    sha256 "0071250789051e9693c59d370359b5f7b6290545d4198e0bfc953ce21940765f"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-212012-851620f/marvel-darwin-amd64"
    sha256 "4f3a1174559ae602b9778ac0a6f4283cf096b1aa2b4be861a1af70169bc220c4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-212012-851620f/marvel-linux-arm64"
    sha256 "8318b6178a0ec52fb5e3b280e493b9a8438614e986b51a460f9e8af9b922ce29"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261202-212012-851620f/marvel-linux-amd64"
    sha256 "456013404076a972d8d6afb25a8cbcd9617ae684f77a69fb3feb728de325e0d2"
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

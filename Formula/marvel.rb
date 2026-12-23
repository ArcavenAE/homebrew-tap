class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.074724.40f43ea"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-074724-40f43ea/marvel-darwin-arm64"
    sha256 "4069613e3e0d67089f1099b6eb83126ed8e87d9deedfb19579e9467290113f59"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-074724-40f43ea/marvel-darwin-amd64"
    sha256 "9679f4c035ffa810b7a52ddb3ee6b7a0245fb96c351f84272d05d1e14fa859d2"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-074724-40f43ea/marvel-linux-arm64"
    sha256 "2c979fb4145514b28c276f800fbf71553c458cf8938cb9d1fd118b1db2557cc2"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-074724-40f43ea/marvel-linux-amd64"
    sha256 "4a4c332ddadafc0b9500c57c6007c4702cdaaa17406aabffeeed829ca057be2e"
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

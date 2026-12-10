class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261210.233114.972a3a8"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-233114-972a3a8/marvel-darwin-arm64"
    sha256 "257fb3e3769d5b538ce4d5a64eed829e9dab5d4b4f4c936432a410023d4239ac"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-233114-972a3a8/marvel-darwin-amd64"
    sha256 "d263a6c3f639d0e81ee7bed57a44e5168d77ecab2fdedc62d253f260c76f0804"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-233114-972a3a8/marvel-linux-arm64"
    sha256 "916915e9c5317fef340fd245d1bab1729ab1d9bf9a7ae01e1cd49994efbe77be"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-233114-972a3a8/marvel-linux-amd64"
    sha256 "df4e32b65a4db22581334388afb36c80e892a72930ac78fad2ca23e794e5089a"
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

class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.131135.8204523"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-131135-8204523/marvel-darwin-arm64"
    sha256 "dd756a89a470515aba3d62b91f731f32c06558e0cbc97a13a174471cd78459ab"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-131135-8204523/marvel-darwin-amd64"
    sha256 "0e7e1c980f051514fed48bcc3dc3abd510807d0e07e9355bcb04669abafc372b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-131135-8204523/marvel-linux-arm64"
    sha256 "b4efff28f88f6a5b947ca03c3fbf139a54efeeef8bfd59c6afa3944f3103b93b"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-131135-8204523/marvel-linux-amd64"
    sha256 "46452051e4662ca1a271cb7483565db7023ef9289994fa35141d1e7e89da7ab2"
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

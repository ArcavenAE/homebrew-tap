class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270101.173139.c9dfb2f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-173139-c9dfb2f/marvel-darwin-arm64"
    sha256 "827f63e79045172e1856dd1250c34952367c6805e402c9a287ea37bc6a546af5"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-173139-c9dfb2f/marvel-darwin-amd64"
    sha256 "8edd0809d0981bfb38c255b44a8d72d51c975aa0468133827d3b77d685658011"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-173139-c9dfb2f/marvel-linux-arm64"
    sha256 "56894f75210669d4884a9cd48de2ea72411acb0e10c62dbcbbac9b3f5158eca8"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270101-173139-c9dfb2f/marvel-linux-amd64"
    sha256 "ee26395f92d1445df467d323ccdc766dd8c733929f65a4e69cdd5d4b7f2ae7b7"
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

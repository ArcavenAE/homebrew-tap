class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261223.133724.78cbaf0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-133724-78cbaf0/marvel-darwin-arm64"
    sha256 "19d0bb84d5a142beb00b2a0796ed9039c4121d9343eb2fe9de2b376fad6cee4c"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-133724-78cbaf0/marvel-darwin-amd64"
    sha256 "1167b21d06b26e3061e1f78712594130e2b7f3972019d7aa24a6d7ac356621d8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-133724-78cbaf0/marvel-linux-arm64"
    sha256 "35c03afa604f46f54a16bac3f8341351b76c2126a13144719d34d67eaaffaf8b"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261223-133724-78cbaf0/marvel-linux-amd64"
    sha256 "7752b07f7833d947fa502103a6ca101f127d936f359a0e34d5ad0b8c30c5ae5c"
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

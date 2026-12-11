class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261211.024447.2be49a0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-024447-2be49a0/marvel-darwin-arm64"
    sha256 "10009e8d0ed1eeed95d2794588293f296180c37658a7d31d3f6eb1ce521c1189"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-024447-2be49a0/marvel-darwin-amd64"
    sha256 "34ad10123e37a9b682e478109b77cb982526d18f37bcc60c13233ce1b2216417"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-024447-2be49a0/marvel-linux-arm64"
    sha256 "11d99f181a01ec6fe279c2863464c74e90533adf62a8d0fa67257f133d121e40"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261211-024447-2be49a0/marvel-linux-amd64"
    sha256 "1ef21bc49c165bbd3b46853af8b732cb58583c6e36b03ce7b84c4796e9ed3d9e"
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

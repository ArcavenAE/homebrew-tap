class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261128.213212.eac0093"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-213212-eac0093/marvel-darwin-arm64"
    sha256 "bf04b3e87850fa154b56942b9d26b4b4506c8ccf1acb4774eda890d56edab389"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-213212-eac0093/marvel-darwin-amd64"
    sha256 "41ceeb2ffabd3a5eedb7f9023f9993a5738015697570cab99f25393045de0644"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-213212-eac0093/marvel-linux-arm64"
    sha256 "73f023176956b5a1572e046888b6942cd07efbbc59df23c636ff92525360a27d"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261128-213212-eac0093/marvel-linux-amd64"
    sha256 "27c16395969c9a60e2ffde9c25fe416bb1f825b86733e3483db36c9c31fe5dfc"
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

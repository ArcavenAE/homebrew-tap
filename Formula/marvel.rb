class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261231.034702.f2539a3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-034702-f2539a3/marvel-darwin-arm64"
    sha256 "c0265c12323e78b9cbe8f4a63d4e00ca2b2e79a4de11ef52ab40595caebe90f4"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-034702-f2539a3/marvel-darwin-amd64"
    sha256 "953ed8a61c05ef312bd12df378e2afe18ea4586ab5653ce02282020cc896cdf2"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-034702-f2539a3/marvel-linux-arm64"
    sha256 "6d6030a4fe36a6d2b0694a79ac94218b183c971fc6461cd765d7145d1d46222e"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261231-034702-f2539a3/marvel-linux-amd64"
    sha256 "3b84fd3b34f5ef06fc77eca5632ed3eca6495d032e36fdd47b88594172c82549"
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

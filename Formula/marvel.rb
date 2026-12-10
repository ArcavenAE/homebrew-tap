class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20261210.174550.4001e3f"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-174550-4001e3f/marvel-darwin-arm64"
    sha256 "505b89d73f9c0ac2048aeb973d5fb181fd1e3022d6c53cb9194c8320829eb0ed"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-174550-4001e3f/marvel-darwin-amd64"
    sha256 "623d62668d09a017ed327dd4eb5f92c897b1f46e7e9bee8c6aaa043e42ec402e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-174550-4001e3f/marvel-linux-arm64"
    sha256 "1fc8d2dd264b5fb38e99acb93e185f375e734f07734eb8977e5131fae8db1f93"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20261210-174550-4001e3f/marvel-linux-amd64"
    sha256 "f8f11c4d31d8e32134119ffe7f369bebedddc01d296b6d6c3d34404c3194210e"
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

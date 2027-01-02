class Marvel < Formula
  desc "Agent orchestration control plane"
  homepage "https://github.com/ArcavenAE/marvel"
  version "0.1.0-alpha.20270102.044546.a706899"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-044546-a706899/marvel-darwin-arm64"
    sha256 "6121f05e9451cfeab3987406a3dafd361b0f8bdab925ed51e4b3110a270912fc"
  elsif OS.mac?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-044546-a706899/marvel-darwin-amd64"
    sha256 "4e270a8b91d872a6f1065044645f22338c61ae3fa5bdf8ae5dea0fddce6803a3"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-044546-a706899/marvel-linux-arm64"
    sha256 "ac4f07e1cf6dee07422e1a0d8e08fa8dcf1a261aec7d0961ad050eda6a49da38"
  elsif OS.linux?
    url "https://github.com/ArcavenAE/marvel/releases/download/alpha-20270102-044546-a706899/marvel-linux-amd64"
    sha256 "7e24661f2c36113b83bc2ab7f26dee37432730c57a752bb303343547afeee068"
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

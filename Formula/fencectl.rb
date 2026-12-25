class Fencectl < Formula
  desc "Local-first 7-layer security control plane, OS kernel sandbox & Zero-Secret Broker for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.3.0/fencectl_1.3.0_darwin_arm64.tar.gz"
      sha256 "c41065aa54f81ff0a8edb2a428647aa3c467b2a0ae7a610b94700cb8e2bb2060"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.3.0/fencectl_1.3.0_darwin_amd64.tar.gz"
      sha256 "80c6991f25f45a2626db2cb2e2332040e1b3d9fbee2909a60e239804500320a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.3.0/fencectl_1.3.0_linux_arm64.tar.gz"
      sha256 "ea429d3b59a4234b6d8cbb74b5c24e4aefca64e757be04a132eaac45557e6d1c"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.3.0/fencectl_1.3.0_linux_amd64.tar.gz"
      sha256 "85d8c62c09d1b1c1670b409db5c5db10f2447f381e90a044fc55c3d84022d5c5"
    end
  end

  def install
    bin.install "fencectl"
  end

  test do
    assert_match "fencectl #{version}", shell_output("#{bin}/fencectl version")
    assert_match "100.0%", shell_output("#{bin}/fencectl eval")
  end
end

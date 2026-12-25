class Fencectl < Formula
  desc "Local-first AST security control plane for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.3.0/fencectl_0.3.0_darwin_arm64.tar.gz"
      sha256 "8e29df31c0883ef5d55be55c53d9f351b1569bb59119f14222c6eb3a6b50ef17"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.3.0/fencectl_0.3.0_darwin_amd64.tar.gz"
      sha256 "4ae3f517235d4ebde8069e26970e131e32270740e493279cad5556f58951734d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.3.0/fencectl_0.3.0_linux_arm64.tar.gz"
      sha256 "c4db7a2502e66b6a1d58c288bce04382704aec46afd951a65e12139cc4d62aeb"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.3.0/fencectl_0.3.0_linux_amd64.tar.gz"
      sha256 "8442fe7fb4e22b0b8281186df57a1977ebea59ecce7794978f8d97c3695b934d"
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

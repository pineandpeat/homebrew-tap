class Fencectl < Formula
  desc "Local-first AST security control plane for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "0.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.2/fencectl_0.5.2_darwin_arm64.tar.gz"
      sha256 "8883ef5982e3314f8efc10a9f8b3c0331e4ae297e50b1ad9b4fe806483500ac6"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.2/fencectl_0.5.2_darwin_amd64.tar.gz"
      sha256 "f9074ff9e4edd5d9f29eaf6d6e0aefae37a4af2d8221c5140f96db1b335925fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.2/fencectl_0.5.2_linux_arm64.tar.gz"
      sha256 "d67224c2a2ee442bd1596a3006adecf9cd9fb02de9e83fc571d224bb46d81e29"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.2/fencectl_0.5.2_linux_amd64.tar.gz"
      sha256 "88ac0ebd4a6d8b549b0c194538bd1766c00e513ba15b785fd6f60498b59ee7a3"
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

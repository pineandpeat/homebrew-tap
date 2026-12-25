class Fencectl < Formula
  desc "Local-first AST security control plane for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.1/fencectl_0.5.1_darwin_arm64.tar.gz"
      sha256 "f5de941948629db9a3899dcd18a4922c9a7fb8794406ec484fbf953f23535072"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.1/fencectl_0.5.1_darwin_amd64.tar.gz"
      sha256 "dcaf3b3ee7047b67f076505a95c70d1a09aae4c71aeed4c34b4abe3db6dd5d63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.1/fencectl_0.5.1_linux_arm64.tar.gz"
      sha256 "d62cad4e1aa7b8755ed82ff458b6c3850e9375a9e4e2cc648d522a096c4695fa"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.1/fencectl_0.5.1_linux_amd64.tar.gz"
      sha256 "38238f4fe28d0a5d73eed806952b4a844c978be4e2ca2ef23f4f732aad0300d3"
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

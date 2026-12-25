class Fencectl < Formula
  desc "Local-first AST security control plane for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.4.0/fencectl_0.4.0_darwin_arm64.tar.gz"
      sha256 "bf04b8cb7984f3bbdced03ae26dd6031a4e1efcbe8c314c523ac3d8d683c20da"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.4.0/fencectl_0.4.0_darwin_amd64.tar.gz"
      sha256 "f0e599b33e0dc753965272f36e26b7f06f9b48ab67360742e0771d752cd0ce67"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.4.0/fencectl_0.4.0_linux_arm64.tar.gz"
      sha256 "b5bd678ac36ac2a7b4a959b3d018c24fbc45a01da88f1c42c50057bf92ef010a"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.4.0/fencectl_0.4.0_linux_amd64.tar.gz"
      sha256 "fd318e0a43d1c6c69f25e8f85e038d456824e7dcae1f487449d4ea261adc7d19"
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

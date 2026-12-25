class Fencectl < Formula
  desc "Local-first AST security control plane for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.0/fencectl_0.5.0_darwin_arm64.tar.gz"
      sha256 "6caae95826e7de18a46c3803e3438e69872c2eef55738dcbd72d9fdd5a1d7487"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.0/fencectl_0.5.0_darwin_amd64.tar.gz"
      sha256 "d25fe101649752ab5589cd644da76e3ce082479eb874f74f34c70f10691d08a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.0/fencectl_0.5.0_linux_arm64.tar.gz"
      sha256 "4c699090ca952a847f4173a7717e3990a845f170b49349dc381065bdaaa59d0c"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.5.0/fencectl_0.5.0_linux_amd64.tar.gz"
      sha256 "01868014ed89697d6a1314fcaa7172a46a1ac3ccbb0f304866c8c5dc19930500"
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

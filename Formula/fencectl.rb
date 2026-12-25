class Fencectl < Formula
  desc "Local-first 7-layer security control plane & OS kernel sandbox for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.0.0/fencectl_1.0.0_darwin_arm64.tar.gz"
      sha256 "476189717fa3885682588003223663bc074d784b8276108766f9b2512d482430"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.0.0/fencectl_1.0.0_darwin_amd64.tar.gz"
      sha256 "e36e60fb635825ab357a5989654cdd79a9153a7d5ea0312affeeccce200a971b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.0.0/fencectl_1.0.0_linux_arm64.tar.gz"
      sha256 "6813fde6f7382b842c70af091bca49be183f25d89297e714913d09656bdb086c"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.0.0/fencectl_1.0.0_linux_amd64.tar.gz"
      sha256 "87bc31afd704ce45c9d5fa16e5bffbc24648d87de217fa1d3ec5c0e9ee0f45bb"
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

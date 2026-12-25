class Fencectl < Formula
  desc "Local-first 7-layer security control plane, OS kernel sandbox & Zero-Secret Broker for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "1.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.3.1/fencectl_1.3.1_darwin_arm64.tar.gz"
      sha256 "41050efbf6e049869635b73fdcb73c52fda43a1dc7304139d62246d832933d8b"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.3.1/fencectl_1.3.1_darwin_amd64.tar.gz"
      sha256 "3f9f5c9bfe2a8b76fee5598e17228734ce906e91e7570c22d4868acd80575826"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.3.1/fencectl_1.3.1_linux_arm64.tar.gz"
      sha256 "ef264b7efd7fa00150765417913f1464050101c4424c824fbac7fde4681890f6"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.3.1/fencectl_1.3.1_linux_amd64.tar.gz"
      sha256 "dc030d60239f10affa804ef7e1b0e2aad66cc5ea7e9f55ba039b2b85ee36ea13"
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

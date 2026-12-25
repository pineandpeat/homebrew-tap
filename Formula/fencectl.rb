class Fencectl < Formula
  desc "Local-first AST security control plane for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.2.0/fencectl_0.2.0_darwin_arm64.tar.gz"
      sha256 "4fa03f91084c5a31685b312bd7e87bd3a6558a55370f030a3bd3ff1ae1ccd2dd"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.2.0/fencectl_0.2.0_darwin_amd64.tar.gz"
      sha256 "4009e528c33fa49e4dcc36f81b41e44e644113ee07bd513ce10bef7e93e0b79f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.2.0/fencectl_0.2.0_linux_arm64.tar.gz"
      sha256 "458059a4a8d60ef7990412f4a606cd9f2e6f22757ef24882f3538c491704b354"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.2.0/fencectl_0.2.0_linux_amd64.tar.gz"
      sha256 "9a94cd75682e274dbac5dc71102ed39c097470fe8b44fa80ac152692e7c5dbf0"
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

class Fencectl < Formula
  desc "Local-first AST security control plane for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.1.0/fencectl_0.1.0_darwin_arm64.tar.gz"
      sha256 "57ac5b801aa98e33da3fa41f49496b6e3101f06e03f85acc0ad26902453cde99"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.1.0/fencectl_0.1.0_darwin_amd64.tar.gz"
      sha256 "c02608953352a8b2edfc97b45b9889a67e5d642f370180e86a3829959170edc5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.1.0/fencectl_0.1.0_linux_arm64.tar.gz"
      sha256 "60329185ff6bb560e7acf88da6a5eed487d1d92c4764e03c8679d8f376c27cc0"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.1.0/fencectl_0.1.0_linux_amd64.tar.gz"
      sha256 "530319905b592e42cacdc0b9b2aca63a8dd47d5ab4a96967f89e9f294fd14a9a"
    end
  end

  def install
    bin.install "fencectl"
  end

  test do
    assert_match "fencectl #{version}", shell_output("#{bin}/fencectl version")
    assert_match "[ALLOW]", shell_output("#{bin}/fencectl check 'echo hello'")
  end
end

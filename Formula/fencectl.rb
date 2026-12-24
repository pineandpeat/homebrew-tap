class Fencectl < Formula
  desc "Local-first AST security control plane for 12 AI coding agents"
  homepage "https://github.com/pineandpeat/fencectl"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.1.1/fencectl_0.1.1_darwin_arm64.tar.gz"
      sha256 "60cda520f067a5be5e235670cc0bf1333510dd903e6395c2c3b07cbc0c374055"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.1.1/fencectl_0.1.1_darwin_amd64.tar.gz"
      sha256 "04c21667db12430ca91d2d70e2407ec6f8baed0f7a7ac2a2eef3557913c89e42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.1.1/fencectl_0.1.1_linux_arm64.tar.gz"
      sha256 "a2a77add9fc88908ee89ec63da92e062a955f7f946008ea078bdb61fb5ab52c0"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v0.1.1/fencectl_0.1.1_linux_amd64.tar.gz"
      sha256 "a072a4bffd6804b5b033422a31b1e15117d9edf440825a2c2d759bfca6b53222"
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

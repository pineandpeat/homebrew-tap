class Fencectl < Formula
  desc "Check AI coding tool calls, repository configuration and staged changes"
  homepage "https://github.com/pineandpeat/fencectl"
  version "1.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.4.0/fencectl_1.4.0_darwin_arm64.tar.gz"
      sha256 "2f3c85dd89450827fd4483b756e1911f24353e24f4462a8e887eb126e6bbc51f"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.4.0/fencectl_1.4.0_darwin_amd64.tar.gz"
      sha256 "912e342e42b4eb65cc1e18e95d52f147949b74aba7a094d9c6853b74fa2a4dbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.4.0/fencectl_1.4.0_linux_arm64.tar.gz"
      sha256 "ba7b86431f41291fc53aa8c8c09aa1d6ab324e996f462a607066f5965fa21b3c"
    else
      url "https://github.com/pineandpeat/fencectl/releases/download/v1.4.0/fencectl_1.4.0_linux_amd64.tar.gz"
      sha256 "0e1e46434eee111d9f415b6395793f5d7c10783f9704ecfeb7fab1595ae8ce08"
    end
  end

  def install
    bin.install "fencectl"
  end

  test do
    assert_equal "fencectl #{version}", shell_output("#{bin}/fencectl version").strip
    assert_match "[ALLOW]", shell_output("#{bin}/fencectl check --role readonly 'git status'")
    denied = shell_output("#{bin}/fencectl check --role readonly 'touch notes.md'", 10)
    assert_match "role/readonly-write-blocked", denied
    refute_predicate testpath/"notes.md", :exist?
    assert_match "249/249 blocked", shell_output("#{bin}/fencectl eval")
  end
end

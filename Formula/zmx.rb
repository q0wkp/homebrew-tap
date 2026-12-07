class Zmx < Formula
  desc "Session persistence for terminal processes"
  homepage "https://github.com/lutianyu2001/zmx"
  version "1.0.3-mod.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.1/zmx-1.0.3-mod.1.1-macos-aarch64.tar.gz"
      sha256 "561d3ce09a6f6bc0da4a381550a8fb832b311172b29d6e1c2483bb353432fe3b"
    end
    on_intel do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.1/zmx-1.0.3-mod.1.1-macos-x86_64.tar.gz"
      sha256 "ddbc1a9eca5818533e8c4e362a1a7c8ca200ef58be9dab5e54455ba2606ea6d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.1/zmx-1.0.3-mod.1.1-linux-aarch64.tar.gz"
      sha256 "aa13b25222746756071461ac0547c2a0afc3a72dac74043151d060a4df22f965"
    end
    on_intel do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.1/zmx-1.0.3-mod.1.1-linux-x86_64.tar.gz"
      sha256 "2bbd93f3970bbf25c90ae0475d048e1df33b8cf09a23a213bbad25b3abda12c1"
    end
  end

  # By its full name: another tap the user has may hold a formula of the same name.
  conflicts_with "q0wkp/tap/zmx-git", because: "both install the zmx program"

  def install
    bin.install "zmx"
    # The license texts of what is built into the program; Homebrew installs LICENSE itself.
    pkgshare.install "third-party"
    generate_completions_from_executable(bin/"zmx", "completions")
  end

  test do
    assert_match "Usage: zmx", shell_output("#{bin}/zmx help")
  end
end

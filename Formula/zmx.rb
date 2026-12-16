class Zmx < Formula
  desc "Session persistence for terminal processes"
  homepage "https://github.com/lutianyu2001/zmx"
  version "1.0.3-mod.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.3/zmx-1.0.3-mod.1.3-macos-aarch64.tar.gz"
      sha256 "e6790e053cd4251d215274874ffcd79ce8ce2c576bb58b5549fa42ab6640b28e"
    end
    on_intel do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.3/zmx-1.0.3-mod.1.3-macos-x86_64.tar.gz"
      sha256 "75b4ddf2d9e4bfff51a77bfdc258f4e4248e864086a9758cfb09f32e8af5337f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.3/zmx-1.0.3-mod.1.3-linux-aarch64.tar.gz"
      sha256 "b0bc40a2fbd0afbaa1dd03c8c03d7f1289eccb3edae0226955b74af88affe9f3"
    end
    on_intel do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.3/zmx-1.0.3-mod.1.3-linux-x86_64.tar.gz"
      sha256 "695ec7054f3419f227e493a0a640fc71738e674c225d55cce301f5b48db6f389"
    end
  end

  # By its full name: another tap the user has may hold a formula of the same name.
  conflicts_with "q0wkp/tap/zmx-git", because: "both install the zmx program"

  def install
    bin.install "zmx"
    # zmx adopt runs zmx-adopt, which it finds beside zmx; only the Linux archives have it.
    bin.install "zmx-adopt" if OS.linux?
    # The license texts of what is built into the program; Homebrew installs LICENSE itself.
    pkgshare.install "third-party"
    generate_completions_from_executable(bin/"zmx", "completions")
  end

  test do
    assert_match "Usage: zmx", shell_output("#{bin}/zmx help")
  end
end

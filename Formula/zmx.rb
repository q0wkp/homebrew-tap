class Zmx < Formula
  desc "Session persistence for terminal processes"
  homepage "https://github.com/lutianyu2001/zmx"
  version "1.0.3-mod.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.2/zmx-1.0.3-mod.1.2-macos-aarch64.tar.gz"
      sha256 "b8766dc0aeb8e8b3388fe8de68ded5bbab3f12188b6930e02cd9a6da70bd7484"
    end
    on_intel do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.2/zmx-1.0.3-mod.1.2-macos-x86_64.tar.gz"
      sha256 "e0a9289c7c259b5261272cdac3caf36eb7e28275730a47a3312ca985ea648763"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.2/zmx-1.0.3-mod.1.2-linux-aarch64.tar.gz"
      sha256 "93ccc70fe826964275139dfbeeab9f38ab2802082d89375abf9a76ebcf93e19f"
    end
    on_intel do
      url "https://github.com/lutianyu2001/zmx/releases/download/v1.0.3-mod.1.2/zmx-1.0.3-mod.1.2-linux-x86_64.tar.gz"
      sha256 "9a8c6824b6de1534606d967166c4f913c1ec8eef2efa3d5dc50a2a591122e886"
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

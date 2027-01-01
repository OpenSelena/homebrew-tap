class OpenOmni < Formula
  desc "Fast terminal media downloader and TUI for 1,800+ sites"
  homepage "https://github.com/OpenSelena/open-omni"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OpenSelena/open-omni/releases/download/v#{version}/open-omni-macos-arm64.tar.gz"
      sha256 "0db0230fa67cde3243a28f99ecfbb82262740ec9372ab5953d7acb5bd1c9ca4e"
    end
    on_intel do
      url "https://github.com/OpenSelena/open-omni/releases/download/v#{version}/open-omni-macos-x86_64.tar.gz"
      sha256 "2c771ea1fde8ff3d32200a930e62486d9f73cf15d0fb0f4ab795bec0e4ce16f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenSelena/open-omni/releases/download/v#{version}/open-omni-linux-aarch64.tar.gz"
      sha256 "f8cf52600671b50d3a11ba195452ef48a18c46f38cd6b9dad9db89f1df629f34"
    end
    on_intel do
      url "https://github.com/OpenSelena/open-omni/releases/download/v#{version}/open-omni-linux-x86_64.tar.gz"
      sha256 "14e65077687c9ae0e618fb4a0e47bf61cd5043bebe96eedf0fda81053fed06fa"
    end
  end

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on "ffmpeg"
  depends_on "gallery-dl"
  depends_on "yt-dlp"

  def install
    bin.install "open-omni"
    bin.install_symlink bin/"open-omni" => "openomni"
    bin.install_symlink bin/"open-omni" => "omni"
    bin.install_symlink bin/"open-omni" => "oo"
  end

  test do
    assert_match "Open Omni", shell_output("#{bin}/open-omni --help")
  end
end

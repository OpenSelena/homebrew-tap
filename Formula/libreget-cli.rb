class LibregetCli < Formula
  desc "Media downloader and archive tool for 1,800+ sites"
  homepage "https://github.com/OpenSelena/libreget"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/OpenSelena/libreget/releases/download/v1.0.2/libreget-cli-1.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "7ddb0861012a7add848d906f42f87c4a209c6e45ced6c8c08d6f97a9b430c07a"
    end
    on_intel do
      url "https://github.com/OpenSelena/libreget/releases/download/v1.0.2/libreget-cli-1.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "0e362cb10cad36b221b6b5373ef3c9533370944ecf45b7d8cd70ba9aca78137b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OpenSelena/libreget/releases/download/v1.0.2/libreget-cli-1.0.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55376a04e1e37e06843e683a3764d289ccadbb3b3d93446440ed0b34f9ed7148"
    end
  end

  def install
    bin.install "libreget-cli"
    bin.install_symlink bin/"libreget-cli" => "libreget"
  end

  test do
    # The crate currently reports its own Cargo.toml version rather than the release tag.
    assert_match "libreget", shell_output("#{bin}/libreget-cli --version")
    assert_match "Download media", shell_output("#{bin}/libreget --help")
  end
end

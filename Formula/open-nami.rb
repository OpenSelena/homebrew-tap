class OpenNami < Formula
  desc "Bulk social media profile downloader for Instagram, TikTok, Facebook & X"
  homepage "https://github.com/OpenSelena/open-nami"
  url "https://github.com/OpenSelena/open-nami/archive/refs/tags/v2.0.1.tar.gz"
  sha256 "af500728bdedae86dfa700782d0c90c085108f8273718ab4802c03ae57ef86bd"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "rust" => :build
  depends_on "ffmpeg"
  depends_on "gallery-dl"
  depends_on "yt-dlp"

  def install
    system "cargo", "install", *std_cargo_args
    bin.install_symlink bin/"open-nami" => "opennami"
    bin.install_symlink bin/"open-nami" => "nami"
    bin.install_symlink bin/"open-nami" => "on"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/open-nami --version")
  end
end

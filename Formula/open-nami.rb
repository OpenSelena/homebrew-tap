class OpenNami < Formula
  desc "Bulk social media profile downloader for Instagram, TikTok, Facebook & X"
  homepage "https://github.com/OpenSelena/open-nami"
  url "https://registry.npmjs.org/open-nami/-/open-nami-1.9.8.tgz"
  sha256 "a8d35e7a800783c35464eeb5407f1c01730e4745b7626bdc32aeb26f4d541009"
  license "MIT"

  livecheck do
    url :stable
  end

  depends_on "ffmpeg"
  depends_on "gallery-dl"
  depends_on "node"
  depends_on "yt-dlp"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "Open Nami", shell_output("#{bin}/open-nami --help")
  end
end

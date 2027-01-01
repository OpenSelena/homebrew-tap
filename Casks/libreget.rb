cask "libreget" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "12f61d378072b475451704160b02c65f3a2e28b0ee41963e3301fdc0cbd83020",
         intel: "1efdbb3fdf1aabed38e69cb9f9dc755eda1e478864bdebfd39d6cbe5642c1072"

  url "https://github.com/OpenSelena/libreget/releases/download/v#{version}/LibreGet_#{version}_#{arch}.dmg"
  name "LibreGet"
  desc "Universal media downloader and tool hub"
  homepage "https://github.com/OpenSelena/libreget"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "LibreGet.app"

  zap trash: [
    "~/Library/Application Support/com.openselena.libreget",
    "~/Library/Caches/com.openselena.libreget",
    "~/Library/Preferences/com.openselena.libreget.plist",
    "~/Library/Saved Application State/com.openselena.libreget.savedState",
  ]
end

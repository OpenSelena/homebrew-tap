cask "libreget" do
  version "1.0.1"

  on_arm do
    sha256 "e971c71e05349c4deeb4fa36cb7999510092910775b53e2cb5d5dd428262afa3"

    url "https://github.com/OpenSelena/libreget/releases/download/v#{version}/LibreGet_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "e9e3ec13953b3eae3108dfa7343210a37b217c262ab431243172a07b54b01ef5"

    url "https://github.com/OpenSelena/libreget/releases/download/v#{version}/LibreGet_#{version}_x64.dmg"
  end

  name "LibreGet"
  desc "Universal media downloader and tool hub"
  homepage "https://github.com/OpenSelena/libreget"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "LibreGet.app"

  zap trash: [
    "~/Library/Application Support/com.openselena.libreget",
    "~/Library/Caches/com.openselena.libreget",
    "~/Library/Preferences/com.openselena.libreget.plist",
    "~/Library/Saved Application State/com.openselena.libreget.savedState",
  ]
end

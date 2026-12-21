cask "musou" do
  version "1.4.3"
  sha256 "43aab500348442d261c38f3460ceb2f6460fef0c0f7be447c6e83043bc39c7ff"

  url "https://musouapp.com/Musou-#{version}.dmg"
  name "Musou"
  desc "Native Swift and Metal window focus and pure black display cutout"
  homepage "https://musouapp.com/"

  livecheck do
    url "https://musouapp.com/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Musou.app"
  binary "#{appdir}/Musou.app/Contents/MacOS/oledctl"

  zap trash: [
    "~/Library/Caches/com.ilveri.oledsaver",
    "~/Library/Caches/local.oledsaver",
    "~/Library/Logs/Musou-state.json",
    "~/Library/Logs/OLEDSaver.log",
    "~/Library/Preferences/com.ilveri.oledsaver.plist",
    "~/Library/Preferences/local.oledsaver.plist",
  ]
end

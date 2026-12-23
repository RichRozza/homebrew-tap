cask "musou" do
  version "1.4.4"
  sha256 "2c9a17521a9b273cd29e8cc87917a466961f6f310a0b8484c1ec24cb18bdba28"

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

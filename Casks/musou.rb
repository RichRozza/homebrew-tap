cask "musou" do
  version "1.2.1"
  sha256 "832efb64f24e0ac80e1c5a11ddb34e0b87fc8a7bf4e67943cc84170720ea25f5"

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

  caveats <<~EOS
    Musou #{version} is currently locally signed under Ilveri LLC while Apple
    organization notarization clears. For first-launch setup steps and SHA-256
    verification, see https://musouapp.com/install.html
  EOS
end

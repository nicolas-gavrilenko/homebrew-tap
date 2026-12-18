cask "keystem" do
  version "1.0.2"
  sha256 "9cb80fdee75221ee27cef7ec63d90f04b1ba44f85b1f5ec23112eae6d60fc766"

  url "https://downloads.consortaudio.com/keystem/Keystem-#{version}.dmg"
  name "Keystem"
  desc "Your Mac text replacements everywhere, even in Figma"
  homepage "https://keystem.app/"

  livecheck do
    url "https://downloads.consortaudio.com/keystem/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Keystem.app"

  zap trash: [
    "~/Library/Application Support/Keystem",
    "~/Library/Caches/com.gavrilenko.Keystem",
    "~/Library/HTTPStorages/com.gavrilenko.Keystem",
    "~/Library/Preferences/com.gavrilenko.Keystem.plist",
  ]
end

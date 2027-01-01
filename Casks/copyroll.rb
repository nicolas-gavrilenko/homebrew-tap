cask "copyroll" do
  version "1.1.1"
  sha256 "887ff00c53eea75fee92745b21d778f4bfa1108cad6974392301ca5d54f8d09b"

  url "https://downloads.consortaudio.com/copyroll/Copyroll-#{version}.dmg"
  name "Copyroll"
  desc "Clipboard history right at your cursor"
  homepage "https://copyroll.app/"

  livecheck do
    url "https://downloads.consortaudio.com/copyroll/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Copyroll.app"

  zap trash: [
    "~/Library/Application Support/Copyroll",
    "~/Library/Caches/com.gavrilenko.Copyroll",
    "~/Library/HTTPStorages/com.gavrilenko.Copyroll",
    "~/Library/Preferences/com.gavrilenko.Copyroll.plist",
  ]
end

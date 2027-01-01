cask "keystem" do
  version "1.0.4"
  sha256 "04d7793f2d4b2198f19c0d7c744545de5041d4775fe7f2c86a29ccc4ed7b1a3c"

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

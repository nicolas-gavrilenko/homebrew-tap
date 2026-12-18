cask "firmclick" do
  version "1.0.0-beta.3"
  sha256 "278de05a4bf0ce5bfbcf53e89d5a2a03b2b757267485f1205467da3677cb50c5"

  url "https://downloads.consortaudio.com/firmclick/Firmclick-#{version}.dmg"
  name "Firmclick"
  desc "Make Force Click do what you actually want"
  homepage "https://firmclick.app/"

  livecheck do
    url "https://downloads.consortaudio.com/firmclick/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Firmclick.app"

  zap trash: [
    "~/Library/Application Support/Firmclick",
    "~/Library/Caches/com.gavrilenko.Firmclick",
    "~/Library/HTTPStorages/com.gavrilenko.Firmclick",
    "~/Library/Preferences/com.gavrilenko.Firmclick.plist",
  ]
end

cask "firmclick" do
  version "1.0.0-beta.5"
  sha256 "1fa2842e1f71edbb88f30b15ff58cb100e0758af6bc649d01928555e66fe9c59"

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

cask "dampen" do
  version "1.0.3"
  sha256 "038b6ec59a6573971c3fe70826fb4afdb189fa9af6e2a23bea8ac0d82c7bba2e"

  url "https://downloads.consortaudio.com/dampen/Dampen-#{version}.dmg"
  name "Dampen"
  desc "Quiet memory, CPU, and battery care for Mac"
  homepage "https://dampen.app/"

  livecheck do
    url "https://downloads.consortaudio.com/dampen/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Dampen.app"

  zap trash: [
    "~/Library/Application Support/Dampen",
    "~/Library/Caches/com.gavrilenko.Dampen",
    "~/Library/HTTPStorages/com.gavrilenko.Dampen",
    "~/Library/Preferences/com.gavrilenko.Dampen.plist",
  ]
end

cask "spotstep" do
  version "1.1.1"
  sha256 "eb9bc2c461069dbe280b226cb2bae4db142e1326efe81751e1c5e1e52e5348f4"

  url "https://downloads.consortaudio.com/spotstep/Spotstep-#{version}.dmg"
  name "Spotstep"
  desc "Interactive visual walkthroughs lit right on your screen"
  homepage "https://spotstep.app/"

  livecheck do
    url "https://downloads.consortaudio.com/spotstep/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Spotstep.app"

  zap trash: [
    "~/Library/Application Support/Spotstep",
    "~/Library/Caches/com.gavrilenko.Spotstep",
    "~/Library/HTTPStorages/com.gavrilenko.Spotstep",
    "~/Library/Preferences/com.gavrilenko.Spotstep.plist",
  ]
end

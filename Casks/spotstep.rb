cask "spotstep" do
  version "1.0.2"
  sha256 "5501e1b49b8f781bbeb52a27fc060bdfbc5af8fbe75b2d43dd515353c82aa9d4"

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

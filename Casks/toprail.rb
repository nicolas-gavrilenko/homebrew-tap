cask "toprail" do
  version "1.0.5"
  sha256 "80a902133fa499eaecc31df5e952af5ea302a9a8b250f09261e15a4853e94167"

  url "https://downloads.consortaudio.com/toprail/Toprail-#{version}.dmg"
  name "Toprail"
  desc "Select text anywhere and act in one floating bar"
  homepage "https://toprail.app/"

  livecheck do
    url "https://downloads.consortaudio.com/toprail/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Toprail.app"

  zap trash: [
    "~/Library/Application Support/Toprail",
    "~/Library/Caches/com.gavrilenko.Toprail",
    "~/Library/HTTPStorages/com.gavrilenko.Toprail",
    "~/Library/Preferences/com.gavrilenko.Toprail.plist",
  ]
end

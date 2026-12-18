cask "toprail" do
  version "1.0.3"
  sha256 "9bebda649f3e9bbbdacff6a96ce057dfdc1287c62f577fda9c6e8ab340c0c89b"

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

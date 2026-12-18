cask "elapse" do
  version "1.0.6"
  sha256 "e32945c8bb3189d60d78c4cbbed75425081a0b3bc75e45c247fbc7d2aaff0903"

  url "https://downloads.consortaudio.com/elapse/Elapse-#{version}.dmg"
  name "Elapse"
  desc "Save conversations you forgot to record"
  homepage "https://getelapse.app/"

  livecheck do
    url "https://downloads.consortaudio.com/elapse/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Elapse.app"

  zap trash: [
    "~/Library/Application Support/Elapse",
    "~/Library/Caches/com.gavrilenko.Elapse",
    "~/Library/HTTPStorages/com.gavrilenko.Elapse",
    "~/Library/Preferences/com.gavrilenko.Elapse.plist",
  ]
end

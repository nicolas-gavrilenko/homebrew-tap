cask "elapse" do
  version "1.1.1"
  sha256 "e105e7aba22fb43863aef640133a836c6374ba977eab822e9dc90acd2ce86c87"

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

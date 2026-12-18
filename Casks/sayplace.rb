cask "sayplace" do
  version "1.0.0-beta.4"
  sha256 "8fc1b8f3f6de41b144c7630b2e3ad90d824e24c014e50da1a2467764a9c80086"

  url "https://downloads.consortaudio.com/sayplace/Sayplace-#{version}.dmg"
  name "Sayplace"
  desc "Speak once, text lands right at your cursor"
  homepage "https://sayplace.app/"

  livecheck do
    url "https://downloads.consortaudio.com/sayplace/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Sayplace.app"

  zap trash: [
    "~/Library/Application Support/Sayplace",
    "~/Library/Caches/com.gavrilenko.Sayplace",
    "~/Library/HTTPStorages/com.gavrilenko.Sayplace",
    "~/Library/Preferences/com.gavrilenko.Sayplace.plist",
  ]
end

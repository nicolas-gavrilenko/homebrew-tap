cask "sayplace" do
  version "1.0.0-beta.6"
  sha256 "b135f39453bd183f8ffb523b9a27da717ef0f6160601ed3548d10c66f93062c3"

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

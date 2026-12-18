cask "copyroll" do
  version "1.0.2"
  sha256 "f9f1d9c18ef0a21d8eabf156ad7a68eed989b9c1b268917b0b2623c5bb2be9fe"

  url "https://downloads.consortaudio.com/copyroll/Copyroll-#{version}.dmg"
  name "Copyroll"
  desc "Clipboard history right at your cursor"
  homepage "https://copyroll.app/"

  livecheck do
    url "https://downloads.consortaudio.com/copyroll/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Copyroll.app"

  zap trash: [
    "~/Library/Application Support/Copyroll",
    "~/Library/Caches/com.gavrilenko.Copyroll",
    "~/Library/HTTPStorages/com.gavrilenko.Copyroll",
    "~/Library/Preferences/com.gavrilenko.Copyroll.plist",
  ]
end

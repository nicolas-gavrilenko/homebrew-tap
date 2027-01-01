cask "dampen" do
  version "1.1.1"
  sha256 "35f5bf316f20f1e57fbba62dd789e685e8e681160dfe6ab2dcd40f608b779317"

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

cask "linehint" do
  version "1.0.2"
  sha256 "22e69faf9454bc854093a38af715fbc242b262898287307c7c45473d1f8df619"

  url "https://downloads.consortaudio.com/linehint/Linehint-#{version}.dmg"
  name "Linehint"
  desc "Inline suggestions right at your cursor"
  homepage "https://linehint.app/"

  livecheck do
    url "https://downloads.consortaudio.com/linehint/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Linehint.app"

  zap trash: [
    "~/Library/Application Support/Linehint",
    "~/Library/Caches/com.gavrilenko.Linehint",
    "~/Library/HTTPStorages/com.gavrilenko.Linehint",
    "~/Library/Preferences/com.gavrilenko.Linehint.plist",
  ]
end

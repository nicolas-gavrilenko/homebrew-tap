cask "linehint" do
  version "1.0.5"
  sha256 "a5361c8bfb84f47f4e91f3d0d3f020ad26b0441316f19f4094f2497938f05ec5"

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

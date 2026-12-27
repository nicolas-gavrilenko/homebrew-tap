cask "linehint" do
  version "1.0.3"
  sha256 "823f98d15d5e53ab4f7b879b71155f7c2fd141450860ad9c7fe18582fef1eb1e"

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

cask "ascope" do
  version "0.1.20"
  sha256 "e1098e16683da8db01eb47ba541f9b51610a978d6ae29928afa989d67ebb2319"

  url "https://api.ascope.app/releases/Ascope-#{version}.dmg?ref=brew"
  name "Ascope"
  desc "Daily App Store and Google Play keyword rank tracker"
  homepage "https://ascope.app/"

  livecheck do
    url "https://api.ascope.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Ascope.app"

  zap trash: [
    "~/Library/Caches/app.ascope.mac",
    "~/Library/Containers/app.ascope.mac",
    "~/Library/HTTPStorages/app.ascope.mac",
    "~/Library/Preferences/app.ascope.mac.plist",
  ]
end

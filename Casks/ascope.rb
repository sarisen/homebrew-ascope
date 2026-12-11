cask "ascope" do
  version "0.1.27"
  sha256 "41a81d055b5c50a0a56bc4f8022a0a7aa9bcedc233c2f281804ea83b849930be"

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

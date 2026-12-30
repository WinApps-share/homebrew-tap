cask "arczip" do
  version "1.3.1,544"
  sha256 "4c281a23c6ab81b782a9b647174c986f4fc58716b8d4ee2f3737b62d205c1e43"

  url "https://download.arczip.app/releases/#{version.csv.first}/#{version.csv.second}/ArcZip-#{version.csv.first}-#{version.csv.second}.dmg"
  name "ArcZip"
  desc "Archive manager with preview and extraction tools"
  homepage "https://arczip.app/"

  livecheck do
    url "https://download.arczip.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "ArcZip.app"

  uninstall quit: "com.maczhang.ArcZip"

  zap trash: [
    "~/Library/Caches/com.maczhang.ArcZip",
    "~/Library/HTTPStorages/com.maczhang.ArcZip",
    "~/Library/Preferences/com.maczhang.ArcZip.plist",
    "~/Library/Saved Application State/com.maczhang.ArcZip.savedState",
  ]
end

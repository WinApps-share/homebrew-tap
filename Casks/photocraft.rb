cask "photocraft" do
  version "0.25.0"
  sha256 "d12736c12a3a2b8b6631437cef6f0317d7451f70b9eac14d2d82d95f8fe93c37"

  url "https://github.com/storytold/photocraft/releases/download/v#{version}/photocraft-#{version}-macos-universal.dmg"
  name "PhotoCraft"
  desc "Image editor"
  homepage "https://getartcraft.com/apps/photocraft"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "PhotoCraft.app"

  zap trash: [
    "~/Library/Application Support/Photocraft",
    "~/Library/Preferences/ai.storyteller.photocraft.plist",
  ]
end

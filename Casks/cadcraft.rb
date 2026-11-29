cask "cadcraft" do
  version "0.21.0"
  sha256  "e5b64321393ae4d2dd3a24c320e57b7d8d4977c0b1b7ec627ee11a4308019c1c"

  url "https://github.com/storytold/cadcraft/releases/download/v#{version}/cadcraft-#{version}-macos-universal.dmg"
  name "CADCraft"
  desc "Computer-aided design and drafting tool"
  homepage "https://github.com/storytold/cadcraft"

  livecheck do
    url "https://github.com/storytold/cadcraft"
    strategy :github_latest
  end

  depends_on :macos

  app "CADCraft.app"

  zap trash: [
    "~/Library/Application Support/ai.storyteller.cadcraft",
    "~/Library/Application Support/CADCraft",
    "~/Library/Preferences/ai.storyteller.cadcraft.plist",
    "~/Library/Saved Application State/ai.storyteller.cadcraft.savedState",
  ]
end

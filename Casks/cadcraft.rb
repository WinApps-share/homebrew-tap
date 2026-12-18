cask "cadcraft" do
  version "0.22.1"
  sha256  "eeea2d3e6ca219570e6656661748d8bea122ac07d62076bd07cc61c76c0ca2bf"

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

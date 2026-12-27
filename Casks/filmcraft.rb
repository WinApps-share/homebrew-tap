cask "filmcraft" do
  version "0.21.1"
  sha256 "9863884af2e4cb3ef357d5ddd373f62c624d62f8fec9f31d09a136b243d533c3"

  url "https://github.com/storytold/filmcraft/releases/download/v#{version}/filmcraft-#{version}-macos-universal.dmg"
  name "FilmCraft"
  desc "Non-linear video editor"
  homepage "https://getartcraft.com/apps/filmcraft"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "FilmCraft.app"

  uninstall quit: "ai.storyteller.filmcraft"

  zap trash: [
    "~/Library/Application Support/FilmCraft/preferences.json",
    "~/Library/Preferences/ai.storyteller.filmcraft.plist",
    "~/Library/Saved Application State/ai.storyteller.filmcraft.savedState",
  ]
end

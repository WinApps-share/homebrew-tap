cask "motrix" do
  arch arm: "arm64", intel: "x64"

  version "2.7.1"
  sha256 arm:   "3801876be4a4c30a2a5d55a50c23f13c5e20abdacbfb3dd37a813d9c30d64b59",
         intel: "58ce4b186e3c404bedacd9f752692e3fede83ab5c915d709b5fccbe2d97e0ed0"

  url "https://github.com/agalwood/Motrix/releases/download/v#{version}/Motrix-#{version}-#{arch}.dmg"
  name "Motrix"
  desc "Open-source download manager"
  homepage "https://motrix.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Motrix.app"

  zap trash: [
    "~/Library/Application Support/Motrix",
    "~/Library/Caches/app.motrix.native",
    "~/Library/Logs/Motrix",
    "~/Library/Preferences/app.motrix.native.plist",
    "~/Library/Saved Application State/app.motrix.native.savedState",
  ]
end

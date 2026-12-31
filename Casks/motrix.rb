cask "motrix" do
  arch arm: "arm64", intel: "x64"

  version "2.7.3"
  sha256 arm:   "7920d83a5d1937f73b5fb000a6c5361439d78be649d211c5c1fc8e73a30b6828",
         intel: "aa5fa727fbf5b99c6a2fa79f556338a6aabe24894566c8d40320279fdb8035af"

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

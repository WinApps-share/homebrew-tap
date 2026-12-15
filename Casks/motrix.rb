cask "motrix" do
  arch arm: "arm64", intel: "x64"

  version "2.6.1"
  sha256 arm:   "2f76fdda9882ca960afcf1fa3819dc44ef8ae25308866d9a14a84fb04eedf88c",
         intel: "ab22c34e2b1f587cd0f207725da3c97888a45f00dae845d137ecb2816a421d93"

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

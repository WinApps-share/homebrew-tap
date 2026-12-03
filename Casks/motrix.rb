cask "motrix" do
  arch arm: "arm64", intel: "x64"

  version "2.5.2"
  sha256 arm:   "48ce1359fc5386b0b15887609875eae30c881a8729b7682d18b1a7b30b9055aa",
         intel: "0141f5115d6e8e02286bca4fd09bae93b8fe68fe80505a302e8bcc791194b7d3"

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

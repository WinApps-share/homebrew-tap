cask "motrix" do
  arch arm: "arm64", intel: "x64"

  version "2.5.1"
  sha256 arm:   "822c3250f7955996db76e80fa653ee9404953056a183e50e3293bf36c19c18f2",
         intel: "c4acdacdc12f0d8eff5fb446ee61aec2546b568f3562326c30efe372c119b8ed"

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

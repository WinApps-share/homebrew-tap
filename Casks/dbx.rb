cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.79"
  sha256 arm:   "3b504149006446543a9b0e2742c5c7dfca0938164b6aeabaaf5c6f019cd9e255",
         intel: "24d4cc6ed47d4a1b418a39aff392c3af3f2d93b011eb0d945e523f6097acf749"

  url "https://github.com/t8y2/dbx/releases/download/v#{version}/DBX_#{version}_#{arch}.dmg"
  name "DBX"
  desc "Database management tool"
  homepage "https://dbxio.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "DBX.app"

  zap trash: [
    "~/Library/Application Support/com.dbx.app",
    "~/Library/Caches/com.dbx.app",
    "~/Library/Logs/com.dbx.app",
    "~/Library/Preferences/com.dbx.app.plist",
    "~/Library/WebKit/com.dbx.app",
  ]
end

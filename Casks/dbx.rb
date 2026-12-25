cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.85"
  sha256 arm:   "aeeb5b25333998295ceb42bc59661443137bfa64d5e4b8d09d0a9e8c3c0ddcba",
         intel: "30d6a29dc7bbf9f08022ffc0c8949d3792b42b355e58c82345b34435bb161a84"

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

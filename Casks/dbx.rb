cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.78"
  sha256 arm:   "636fee894c9682fe2e134669e1b01e4fdad4d1fe14fe6b7585e9a3309c26ca7d",
         intel: "ede787683f747fa8f271405f8ed069d07076f34bef610dbccb2ddb6c57be0f4f"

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

cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.77"
  sha256 arm:   "eb579723ab27ec4a254f2660a10d156f1fd30fdb2070c9260347fa0b918f3373",
         intel: "641c4be8f825ce7030d900ee4b19db5326596243a0e7232ec9f0c548de7f9b9c"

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

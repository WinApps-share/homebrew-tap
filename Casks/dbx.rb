cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.86"
  sha256 arm:   "a57cfe555b26a650222809eae7a6cc7e121477b862edd1d2333517c50c8d0b2d",
         intel: "c1ac3db1973024c5db5537480acc583165952b13a7c4004ef1c9a49ef8b4c8ec"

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

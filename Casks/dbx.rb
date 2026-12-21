cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.84"
  sha256 arm:   "1c9242b0a2c9f98c34933b1c57216f9efb44a56c5da5e0424f564b0c1774ff62",
         intel: "847f8553d2b2a548d4e5fd5935800a39100cab5a9c8fcafbdff8d3d8d525e3f3"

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

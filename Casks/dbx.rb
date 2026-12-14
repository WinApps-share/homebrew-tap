cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.80"
  sha256 arm:   "78e375b87833558ae09e4e62683514545fd35251e9393a225173b2dfc8b7adcb",
         intel: "3904b71effd4f748a315fbd5be593b31b4d07f8e0c1f4beaed2a113784bdd8d3"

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

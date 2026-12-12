cask "ab-download-manager" do
  arch arm: "arm64", intel: "x64"

  version "1.12.0"
  sha256 arm:   "0051ea99facc05ff8d1618ceb5b225f4abd0cdd102bdb664a97c9f49f124b799",
         intel: "750ce023fdfb241a876546f8c9e0836392254ad73b306eb561aa95f5e13173f1"

  url "https://github.com/amir1376/ab-download-manager/releases/download/v#{version}/ABDownloadManager_#{version}_mac_#{arch}.dmg"
  name "AB Download Manager"
  desc "Download manager that speeds up your downloads"
  homepage "https://abdownloadmanager.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "ABDownloadManager.app"

  uninstall quit:       "com.abdownloadmanager.desktop",
            login_item: "ABDownloadManager",
            delete:     "~/Library/LaunchAgents/AB Download Manager.plist"

  zap trash: [
    "~/.abdm",
    "~/Library/Preferences/com.abdownloadmanager.desktop.desktop.plist",
  ]
end

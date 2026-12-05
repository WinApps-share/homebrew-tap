cask "mister-download-manager" do
  arch arm: "arm64", intel: "X86_64"

  version "0.5.2"
  sha256 arm:   "0217160ba08f56c5dad07642508828f259fcc283ed0b930514af712cf01aeea6",
         intel: "1c4bbdf1450a841299db658d74dcb4db9912deaafd119f26557f0b4ba4951f8a"

  url "https://github.com/anefzaoui/misterdownloadmanager/releases/download/v#{version}/MisterDownloadManager-#{version}-macos-#{arch}-experimental.dmg"
  name "Mister Download Manager"
  desc "Ultimate open-source, clean-room download manager"
  homepage "https://github.com/anefzaoui/misterdownloadmanager"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Mister Download Manager.app"

  uninstall quit: "io.github.anefzaoui.misterdownloadmanager"

  zap trash: [
    "/Users/ayong/Library/Application Scripts/io.github.anefzaoui.misterdownloadmanager.safari",
    "/Users/ayong/Library/Application Support/misterdownloadmanager",
    "/Users/ayong/Library/Containers/io.github.anefzaoui.misterdownloadmanager.safari",
    "/Users/ayong/Library/Preferences/io.github.anefzaoui.misterdownloadmanager.plist",
  ]
end

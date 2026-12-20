cask "mister-download-manager" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.1"
  sha256 arm:   "daf5bba9ac775323e5ed3413c12fdbe3aea82e6df35953121ccb45f3a02ec96f",
         intel: "548f822c4e3923b87958beebbe75cd26b58e31f774df5227a11d89c97b1178df"

  url "https://github.com/anefzaoui/misterdownloadmanager/releases/download/v#{version}/MisterDownloadManager-#{version}-macos-#{arch}.dmg"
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
    "~/Library/Application Scripts/io.github.anefzaoui.misterdownloadmanager.safari",
    "~/Library/Application Support/misterdownloadmanager",
    "~/Library/Containers/io.github.anefzaoui.misterdownloadmanager.safari",
    "~/Library/Preferences/io.github.anefzaoui.misterdownloadmanager.plist",
  ]
end

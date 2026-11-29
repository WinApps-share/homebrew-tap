cask "gopeed-app" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0"
  sha256 arm:   "f82fc70fbbe7c36079d4a43a5f0a2f17345e5f3a55a4a2a7c6ac5964551c2ffd",
         intel: "8a248934f3a432cc42a2c3c56eaf76950d5f3c287f37b32d2a5725722a3c6165"

  url "https://github.com/GopeedLab/gopeed/releases/download/v#{version}/Gopeed-v#{version}-macos-#{arch}.dmg"
  name "Gopeed"
  desc "跨平台的 Gopeed 多线程下载器"
  homepage "https://gopeed.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Gopeed.app"

  zap trash: [
    "~/Library/Application Support/com.gopeed.gopeed",
    "~/Library/Application Support/CrashReporter/Gopeed_*.plist",
    "~/Library/Preferences/com.gopeed.gopeed.plist",
  ]
end

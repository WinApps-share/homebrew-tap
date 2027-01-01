cask "gopeed-app" do
  arch arm: "arm64", intel: "amd64"

  version "2.1.0"
  sha256 arm:   "be0212ec5e2be612f42f3cc537c4d2364ec16332d0a76b2941f8fe378c8f7cdc",
         intel: "e850c92407072beb75ea45b481407eb60f21c34f54ef4aadffe98a7e12b84aee"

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

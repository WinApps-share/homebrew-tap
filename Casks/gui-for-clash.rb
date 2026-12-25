cask "gui-for-clash" do
  arch arm: "arm64", intel: "amd64"

  version "1.30.0"
  sha256 arm:   "078a82aab9043f7b546131a4b3b4c0b67dfdbd79b059fae7512bd419d35dec6e",
         intel: "fb6067cafddef382f04e4abfb5994d6815dfb0c6b9790a3423857c2021f87048"

  url "https://github.com/GUI-for-Cores/GUI.for.Clash/releases/download/v#{version}/GUI.for.Clash-darwin-#{arch}.zip"
  name "GUI for Clash"
  desc "跨平台的 Clash 图形界面客户端"
  homepage "https://github.com/GUI-for-Cores/GUI.for.Clash"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "GUI.for.Clash.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "GUI.for.Clash.app"],
        base: :appdir
  end

  zap trash: [
    "~/Library/Application Support/GUI.for.Clash",
    "~/Library/Caches/com.wails.GUI.for.Clash",
    "~/Library/Preferences/com.wails.GUI.for.Clash.plist",
    "~/Library/WebKit/com.wails.GUI.for.Clash",
  ]
end

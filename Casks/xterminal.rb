cask "xterminal" do
  arch arm: "arm64", intel: "x64"

  version "5.12.66"
  sha256 arm:   "0ec03b2da713f309a875294a29786ed8022e6a1f1c5714ac9db2b13efae704d2",
         intel: "0e8b4ce70368bdf9a1215ac465e0428b3d150c36b2badd9ce4aa9c442b769c22"

  url "https://cdn-cn.xterminal.cn/downloads/XTerminal-#{version}-mac-#{arch}.dmg",
      verified: "cdn-cn.xterminal.cn/downloads/"
  name "XTerminal"
  desc "集成系统监控、文件管理等多功能 SSH 工具"
  homepage "https://www.terminal.icu/"

  livecheck do
    url "https://api.xterminal.cn/server/electron/version3"
    strategy :json do |json|
      json.dig("mac", "version")
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "XTerminal.app"

  zap trash: [
    "~/Library/Application Support/xterminal",
    "~/Library/Application Support/xterminal.windows.json",
    "~/Library/Caches/cn.xterminal.www",
    "~/Library/Caches/cn.xterminal.www.ShipIt",
    "~/Library/Caches/xterminal-updater",
    "~/Library/HTTPStorages/cn.xterminal.www",
    "~/Library/Logs/xterminal",
    "~/Library/Preferences/ByHost/cn.xterminal.www.ShipIt.*.plist",
    "~/Library/Preferences/cn.xterminal.www.plist",
  ]
end

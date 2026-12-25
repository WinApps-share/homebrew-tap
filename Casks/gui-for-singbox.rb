cask "gui-for-singbox" do
  arch arm: "arm64", intel: "amd64"

  version "1.30.0"
  sha256 arm:   "b2fb6b8d3ba95e467cc8ed34e0599c8f986d0ee8fa935523c1d5f94569997bda",
         intel: "8610de0d419497f462442b78254e1eb48c90d38998a899f11998f419dd20487f"

  url "https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/download/v#{version}/GUI.for.SingBox-darwin-#{arch}.zip"
  name "GUI for SingBox"
  desc "跨平台的 singbox 图形界面客户端"
  homepage "https://github.com/GUI-for-Cores/GUI.for.SingBox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "GUI.for.SingBox.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "GUI.for.SingBox.app"],
        base: :appdir
  end

  zap trash: [
    "~/Library/Application Support/GUI.for.SingBox",
    "~/Library/Caches/com.wails.GUI.for.SingBox",
    "~/Library/Preferences/com.wails.GUI.for.SingBox.plist",
    "~/Library/WebKit/com.wails.GUI.for.SingBox",
  ]
end

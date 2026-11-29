cask "proxypin" do
  version "1.4.1"
  sha256 "bc3efba946c7253b026ab146ce2d5091e6249f0c15d5e096d7019cd2bee2b2ff"

  url "https://github.com/wanghongenpin/proxypin/releases/download/v#{version}/proxypin-macos-#{version}.dmg"
  name "ProxyPin"
  desc "开源的跨平台 HTTP/HTTPS 抓包工具"
  homepage "https://github.com/wanghongenpin/proxypin"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ProxyPin.app"

  zap trash: [
    "~/Library/Application Support/ProxyPin",
    "~/Library/Caches/com.proxy.pin",
    "~/Library/Preferences/com.proxy.pin.plist",
  ]
end

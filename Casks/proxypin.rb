cask "proxypin" do
  version "1.4.2"
  sha256 "b7031f66b4617593d0e46326308d55ef451b4a308174260ebc33472c0e519f60"

  url "https://github.com/wanghongenpin/proxypin/releases/download/v#{version}/proxypin-macos-#{version}.dmg"
  name "ProxyPin"
  desc "开源的跨平台 HTTP/HTTPS 抓包工具"
  homepage "https://github.com/wanghongenpin/proxypin"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "ProxyPin.app"

  zap trash: [
    "~/Library/Application Support/ProxyPin",
    "~/Library/Caches/com.proxy.pin",
    "~/Library/Preferences/com.proxy.pin.plist",
  ]
end

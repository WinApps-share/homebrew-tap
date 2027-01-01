cask "res-downloader" do
  version "4.0.0"
  sha256 "824ad1093d9adf1505f749476f4e4f6e902e9f874f23ca8bb6d794c71aac1ba3"

  url "https://github.com/putyy/res-downloader/releases/download/#{version}/res-downloader_#{version}_mac_universal.dmg"
  name "Res Downloader"
  desc "视频号、小程序、抖音、快手、小红书、直播流、m3u8、酷狗、QQ音乐等常见网络资源下载工具"
  homepage "https://github.com/putyy/res-downloader"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "res-downloader.app"

  zap trash: [
    "~/Library/Caches/com.wails.res-downloader",
    "~/Library/Preferences/com.wails.res-downloader.plist",
    "~/Library/Preferences/res-downloader",
    "~/Library/WebKit/com.wails.res-downloader",
  ]
end

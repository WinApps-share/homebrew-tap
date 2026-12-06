cask "musicfree" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "0a9bdd6928168af5a76f11a0b1030a37c9b895ef8bab98039227981b8a3c887a",
         intel: "0cb1c43fca402fb73d00a58f4dba7049343ccba4755ebcb0bd2f89d176f23f67"

  url "https://github.com/maotoumao/MusicFreeDesktop/releases/download/v#{version}/MusicFree-#{version}-darwin-#{arch}.dmg"
  name "MusicFree"
  desc "插件化、定制化、无广告的免费音乐播放器"
  homepage "https://github.com/maotoumao/MusicFreeDesktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MusicFree.app"

  zap trash: [
    "/Users/ayong/Library/Application Support/MusicFree",
    "/Users/ayong/Library/Logs/MusicFree",
    "/Users/ayong/Library/Preferences/fun.upup.musicfree.plist",
  ]
end

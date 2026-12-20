cask "musicfree" do
  arch arm: "arm64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "8ee82abe7fb121fdb88c6a13c23ad492805754fd9b05cc9d5e4f47703b2ebc43",
         intel: "c7452b60aebe6ed4efe4f4b03e1160f8e87e16ab4048e3045efb54188fe2ebd1"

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
    "~/Library/Application Support/MusicFree",
    "~/Library/Logs/MusicFree",
    "~/Library/Preferences/fun.upup.musicfree.plist",
  ]
end

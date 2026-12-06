cask "musicfree" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "98aa90972411c453d32ae77057e3d974ffc886f30e3bff754dd6c8cb1e22acf9",
         intel: "caed9e227e8fb793e1a77ea98d44479eec9acefa37cb52bd573386b9e35d6be6"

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

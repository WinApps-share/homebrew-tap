cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0"
  sha256 arm:   "ad81f9cf0ec96345e62237a52ab546ea4929fc94f6cecef04fc93de766b18279",
         intel: "2d809bf4606b0ee8665b4fa102499d7721bee63464be280a0c9587f7bab88570"

  url "https://github.com/ayangweb/EcoPaste/releases/download/v#{version}/ecopaste-#{version}-macos-#{arch}.dmg"
  name "EcoPaste"
  desc "Clipboard manager"
  homepage "https://github.com/ayangweb/EcoPaste"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "EcoPaste.app"

  zap trash: [
    "~/Library/Application Support/com.ayangweb.eco-paste",
    "~/Library/Caches/com.ayangweb.eco-paste",
    "~/Library/Logs/com.ayangweb.eco-paste",
    "~/Library/Preferences/com.ayangweb.eco-paste.plist",
    "~/Library/WebKit/com.ayangweb.eco-paste",
  ]
end

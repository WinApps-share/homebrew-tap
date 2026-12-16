cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "ab81fae875437fb630cf8a4a61f4c8b747cbd79a718aabfc011c6204a0c306e8",
         intel: "f81274f14c0939a1c11a97ccc252f4d844a85011a228450a21c8165b2c164b67"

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

cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.2.0"
  sha256 arm:   "05f6f6f8fb888e53f1488d97e7536927fdb8a1c23b48486b8b037d8031b5425f",
         intel: "19fb7442c67a4c3287918247a3635a01b48f3e3ce50a62a84fb754c564e339b3"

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

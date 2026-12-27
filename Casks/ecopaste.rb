cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.4.0"
  sha256 arm:   "7839439b272914f89e1baa076c9e079266b377a7caabba71d552950e93a82b30",
         intel: "0b5698eb7f127d16043b8e1681f2facc8e6b9a0697309c46dd7e8dbaa650f5f6"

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

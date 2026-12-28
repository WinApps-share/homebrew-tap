cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.4.1"
  sha256 arm:   "7daffeef3a891ffcffe8833d298409f2e683789b4bb32601120e6c4de0b89ec4",
         intel: "751a42aa8a42093cfde8d85ed1a37ce0cdf7726e856831c944e45d1dde19b8af"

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

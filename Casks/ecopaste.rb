cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.4.2"
  sha256 arm:   "a95ce54c0bf7cb670e6745b5326dd2682fc52fd3c42cf94eb06b6623c9439fd2",
         intel: "c336ff8f5b6ba85d7cb4159e45aabd53ec38c121dc09ffce20cfec602c283346"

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

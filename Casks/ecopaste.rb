cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.3.0"
  sha256 arm:   "47b590e1dc818a8b59ff81d0c2ec7b3fbce5c124b9090b2669402495f9a480f0",
         intel: "1b1479009bab249c351f849c347ae27dff0daa5bc9d2feb5407aa964a10549af"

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

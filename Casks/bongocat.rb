cask "bongocat" do
  arch arm: "aarch64", intel: "x64"

  version "2.4.2"
  sha256 arm:   "8e20de129db6f10521e480cc9240d990b91de5b9d44b600158fdfa5866cecd7c",
         intel: "b037269fbc757cbf0f9d6a41efaedc61027b624b34e049c0123cb642ac2f4e2c"

  url "https://github.com/ayangweb/BongoCat/releases/download/v#{version}/BongoCat-#{version}-#{arch}.dmg"
  name "BongoCat"
  desc "小猫桌宠互动软件"
  homepage "https://github.com/ayangweb/BongoCat"

  depends_on macos: :monterey

  app "BongoCat.app"

  zap trash: [
    "~/Library/Application Support/com.ayangweb.BongoCat",
    "~/Library/Caches/com.ayangweb.BongoCat",
    "~/Library/Logs/com.ayangweb.BongoCat",
    "~/Library/WebKit/com.ayangweb.BongoCat",
  ]
end

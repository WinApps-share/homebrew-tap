cask "flclash" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.7"
  sha256 arm:   "d7af796411493b5dbdd0771d48d7eb83bb2677da3470134a8255a466c889a498",
         intel: "b7cf75e422c5605ada6684858513569447968ee8c4623a4b5a0867fd2582712b"

  url "https://github.com/chen08209/FlClash/releases/download/v#{version}/FlClash-#{version}-macos-#{arch}.dmg"
  name "FlClash"
  desc "Based on Clasheta, a multi-platform proxy client"
  homepage "https://github.com/chen08209/FlClash/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "FlClash.app"

  zap trash: [
    "~/Library/Application Support/com.follow.clash",
    "~/Library/Caches/com.follow.clash",
    "~/Library/Preferences/com.follow.clash.plist",
  ]
end

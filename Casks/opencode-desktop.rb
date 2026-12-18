cask "opencode-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.6.4"
  sha256 arm:   "c78ddc0d21a18069bd50035165b42deb6e7e720f1671c1f8b90b49dce80d8caf",
         intel: "e7939b6e8ce21b4414a0f164d6696d07f1fbe231b9c5e301ce5e6b1a39752856"

  url "https://github.com/anomalyco/opencode/releases/download/v#{version}/opencode-desktop-mac-#{arch}.dmg"
  name "OpenCode"
  desc "AI coding agent desktop client"
  homepage "https://opencode.ai/"

  livecheck do
    url :url
    strategy :github_releases do |releases, _regex|
      mac_assets = %w[opencode-desktop-mac-arm64.dmg opencode-desktop-mac-x64.dmg]
      releases.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        assets = release.fetch("assets", []).map { |asset| asset["name"] }
        next unless mac_assets.all? { |asset| assets.include?(asset) }

        release["tag_name"]&.[](/\Av?(\d+(?:\.\d+){2})\z/i, 1)
      end
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "OpenCode.app"

  zap trash: [
    "~/Library/Application Support/ai.opencode.desktop",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.opencode.desktop.sfl*",
    "~/Library/Caches/ai.opencode.desktop",
    "~/Library/HTTPStorages/ai.opencode.desktop",
    "~/Library/Logs/ai.opencode.desktop",
    "~/Library/Preferences/ai.opencode.desktop.plist",
    "~/Library/Saved Application State/ai.opencode.desktop.savedState",
    "~/Library/WebKit/ai.opencode.desktop",
  ]
end

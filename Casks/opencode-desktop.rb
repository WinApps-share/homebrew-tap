cask "opencode-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.6.3"
  sha256 arm:   "7175c22589602f95d47333b74594f245ef725b405112a17a2d03260c88fd7574",
         intel: "9800ef55fa4f6e1ec3ce7ffb4e930c29ecd1c767ef200519e712ce0ca2312305"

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

cask "opencode-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.6.7"
  sha256 arm:   "b2a4ae8edd7df5692b5a5550aed2f7fd7307be54ec7cff7daf91d3514c3afdb6",
         intel: "e0cbd668d3f36ae31fb0d74107ea8edbb35def100cf58041bb19ae0a55ac0541"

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

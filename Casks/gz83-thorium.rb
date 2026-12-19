cask "gz83-thorium" do
  arch arm: "ARM64", intel: "x64"

  version "M159.0.8154.74"
  sha256  arm:   "00b4a218cb6d86129ac8c5e0c3d463d58c3d11d41e29a1c4606da15de0b561e4",
          intel: "308dea2eabdba80488c0dbdfb79a277fa01778bf1a866ec0669f963294c07cae"

  url "https://github.com/gz83/thorium/releases/download/#{version}/Thorium_MacOS_#{arch}.dmg"
  name "Thorium"
  desc "Chromium-based web browser"
  homepage "https://github.com/gz83/thorium"

  livecheck do
    url :url
    regex(/^(M?\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Thorium.app", target: "Thorium Browser.app"
  command_wrapper "thorium",
                  executable: "#{appdir}/Thorium Browser.app/Contents/MacOS/Thorium"

  zap trash: [
    "~/Library/Application Support/Thorium",
    "~/Library/Caches/Thorium",
    "~/Library/Preferences/org.chromium.Thorium.plist",
    "~/Library/Saved Application State/org.chromium.Thorium.savedState",
  ]
end

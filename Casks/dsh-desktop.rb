cask "dsh-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.24"
  sha256 arm:   "059e312fab4b157b73a78c935ece9abbb345203595903c309ad7f36d569261c8",
         intel: "126514db183d566598def11c5e6bf8ba6724a92cef295130282e07e4348a9205"

  url "https://github.com/anywhere-labs/dsh-desktop/releases/download/v#{version}-next/DSH-NEXT-#{version}-next-#{arch}.dmg"
  name "DeepSeek Desktop"
  desc "第三方 DeepSeek Desktop 客户端"
  homepage "https://github.com/anywhere-labs/dsh-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "DSH NEXT.app"

  zap trash: "~/Library/Application Support/DSH NEXT"
end

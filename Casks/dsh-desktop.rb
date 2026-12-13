cask "dsh-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.26"
  sha256 arm:   "322517e3084cf6d0c30e98bec1e5e669ba8259d670befd5f83059fc2ad97ffbd",
         intel: "7e222acd5fddddb12432ab3bd7a9b5291ad2e66a2b8f861d629d069978a0793f"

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

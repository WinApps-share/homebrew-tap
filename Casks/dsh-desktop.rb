cask "dsh-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.31"
  sha256 arm:   "f99ff171de9f8fff26c9cebdd8b3ac8af834374f2391d93a90a696e169f98b1a",
         intel: "e932a9a02da20cc262dd2b3a990fc13deda42322705ce05fc64f07de87f710c5"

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

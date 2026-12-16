cask "dsh-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.29"
  sha256 arm:   "e2dec8028af74dd6b0be7b42826ebdce88f2ce34d7daddba7366d0649f4fa0c2",
         intel: "1d01cb71ce18225eafcd3d72b2adee3ec8e325632e1672199a81f4b715637524"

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

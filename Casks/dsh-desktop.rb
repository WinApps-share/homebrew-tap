cask "dsh-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.27"
  sha256 arm:   "cb20ca764081822648c9e4204f81ae817c094af71be1d7deeacd64ea423e930d",
         intel: "dcbd3749390ebb1f35ca59f1260d188ad577ce8442380ddd6cbde11923333925"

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

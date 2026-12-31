cask "dsh-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.32"
  sha256 arm:   "6ccc08bd339f368150c4fe7cd8339206bc831963d5935984febae4384812d973",
         intel: "ae9b373fe7ef8d175100fcb7b90f704e912793f1daaa0205f0a1fbdb77c87b0e"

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

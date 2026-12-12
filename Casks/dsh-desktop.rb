cask "dsh-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.25"
  sha256 arm:   "1267ae0a4ab297ad5674f16683240fc974aca1f1ae952dbdea1e16203ea1dbc6",
         intel: "0ec62dbe30bc23ff931e5ac45323218a595afeb0e4b4c925a05b6f91016799ed"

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

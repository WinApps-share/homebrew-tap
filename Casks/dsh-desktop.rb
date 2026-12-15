cask "dsh-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.28"
  sha256 arm:   "3d9183adb533933e5435f6f8e3721a070528f3b2977de971cbf4cfd8f26cffbf",
         intel: "c72875311e3e2e8f03137a4effa3e53da028b6cbe73324d9b20ae83646c65cf8"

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

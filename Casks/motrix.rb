cask "motrix" do
  arch arm: "arm64", intel: "x64"

  version "2.7.2"
  sha256 arm:   "b3231e0540dd23928fa2c58e4e8df20ff34eaa28aefc39ad38b55ec9603c99cc",
         intel: "408b841780d210f0d829ef8c3c06291572d6e21f0ce5dc31ac2c0562d71fd1a4"

  url "https://github.com/agalwood/Motrix/releases/download/v#{version}/Motrix-#{version}-#{arch}.dmg"
  name "Motrix"
  desc "Open-source download manager"
  homepage "https://motrix.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Motrix.app"

  zap trash: [
    "~/Library/Application Support/Motrix",
    "~/Library/Caches/app.motrix.native",
    "~/Library/Logs/Motrix",
    "~/Library/Preferences/app.motrix.native.plist",
    "~/Library/Saved Application State/app.motrix.native.savedState",
  ]
end

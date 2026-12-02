cask "sideloadly" do
  version "0.80.0"
  sha256 "c6eed83d4de4446389f6e3d4537007e757888cdb5c7763ad3cbcc7227225d470"

  url "https://sideloadly.io/SideloadlySetup.dmg?version=#{version}"
  name "Sideloadly"
  desc "Sideload IPA files to iOS devices"
  homepage "https://sideloadly.io/"

  livecheck do
    url "https://sideloadly.io/#changelog"
    regex(%r{v(\d+(?:\.\d+)+)</span>}i)
  end

  depends_on macos: :monterey

  app "Sideloadly.app"

  zap trash: [
    "~/Library/Application Support/CrashReporter/Sideloadly_*.plist",
    "~/Library/LaunchAgents/io.sideloadly.daemon.plist",
    "~/Library/Preferences/io.sideloadly.sideloadly.plist",
  ]

  caveats do
    requires_rosetta
  end
end

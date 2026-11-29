cask "downlink" do
  version "1.3.17"
  sha256 "9fc6c5b2928434c86496cc967ff6d9d50cb2e4c871d8fa94e06f7c88d1e4a3ef"

  url "https://github.com/007ayong/Downlink/releases/download/v#{version}/downlink-v#{version}-safari.pkg"
  name "Downlink"
  desc "Safari extension for downloading videos from websites"
  homepage "https://github.com/007ayong/Downlink"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "downlink-v#{version}-safari.pkg"

  uninstall quit:    "cc.winapps.downlink",
            pkgutil: "cc.winapps.downlink.installer"
end

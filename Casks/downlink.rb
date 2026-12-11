cask "downlink" do
  version "1.3.20"
  sha256 "3e5da839a518428a791ff1f3d706f2c9af4743c5825f0a6767ff36243fc67657"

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

cask "downlink" do
  version "1.3.19"
  sha256 "3b3a8a22d58e16ae8a386aecdf62392f92ad780e1e556aa4597fd1b999d07020"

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

cask "downlink" do
  version "1.3.18"
  sha256 "f3d3ec551a59699dafca1782330641bca98fc7ba369f70f90784f5cbe748aecc"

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

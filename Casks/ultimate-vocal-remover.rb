cask "ultimate-vocal-remover" do
  arch arm: "arm64", intel: "x86_64"

  version "6.0.3"
  sha256 arm:   "19d7b6e14d568113caf1a2f5862cc13562145b9e0cdf8a991833e25d42ffc611",
         intel: "890f9a35e9124baeef16e690f8d5892a85291354409032ad864e72225d82b3a5"

  on_arm do
    depends_on macos: :ventura
  end
  on_intel do
    depends_on macos: :monterey
  end

  url "https://github.com/Anjok07/ultimatevocalremovergui/releases/download/v#{version}/Ultimate_Vocal_Remover_v#{version.dots_to_underscores}_MacOS_#{arch}.dmg"
  name "Ultimate Vocal Remover"
  desc "AI-powered audio source separation and vocal removal"
  homepage "https://ultimatevocalremover.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Ultimate Vocal Remover 6.app"

  uninstall quit: "com.ultimatevocalremover.uvr6"

  zap trash: "~/Library/Application Support/UVR"

  caveats <<~EOS
    Ultimate Vocal Remover 6 is not signed with an Apple Developer certificate.
    macOS may block it from opening. Consult the official installation guide.

    The Apple Silicon build requires macOS Ventura 13.4 or later.
    GPU acceleration on Apple Silicon requires macOS Sonoma 14 or later.
  EOS
end

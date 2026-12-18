cask "cxasm-ndd" do
  version "3.9.4"
  sha256 "0d3485e45d5cb7e09d6caab517bcd2d72ff12c8577d7d277b644f8fb93b1bb86"

  url "https://gitee.com/cxasm/notepad--/releases/download/v#{version}/Notepad--v#{version}-mac_arm64_12.3.dmg"
  name "Notepad--"
  desc "轻量级文本编辑器"
  homepage "https://gitee.com/cxasm/notepad--"

  livecheck do
    url "https://gitee.com/api/v5/repos/cxasm/notepad--/releases/latest"
    strategy :json do |json|
      json["tag_name"]&.delete_prefix("v")
    end
  end

  depends_on macos: :ventura

  app "Notepad--.app"
end

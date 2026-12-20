cask "jynx" do
  version "1.5.3"
  sha256 "e4494f84dca4ff3ac4dd687b7025de762f58aaa69a1e0dc8bd11041ebda78eab"

  url "https://github.com/jynxapp/jynx/releases/download/mac-v#{version}/JynxMac-#{version}.zip"
  name "Jynx Mac Companion"
  desc "Menu bar companion for Jynx hands-free voice control of AI coding agents"
  homepage "https://getjynx.app/mac"

  livecheck do
    url :url
    regex(/^mac-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Jynx Mac.app"

  zap trash: [
    "~/Library/Application Support/JynxMac",
    "~/Library/Preferences/app.getjynx.mac.plist",
  ]
end

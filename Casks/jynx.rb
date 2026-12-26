cask "jynx" do
  version "1.9.0"
  sha256 "43f6ebbc70596a6a6bc7248fbf766289697bca48fe431b7dba8ebdb61f626eb5"

  url "https://github.com/jynxapp/jynx/releases/download/mac-v#{version}/JynxMac-#{version}.dmg"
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

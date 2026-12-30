cask "jynx" do
  version "1.9.10"
  sha256 "e7b309b29771e944f78e57211b8f3315b3bf74720699569e38a33a47a2ec9d4f"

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

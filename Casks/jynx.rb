cask "jynx" do
  version "1.9.8"
  sha256 "c410b42feb28014ccec292a141fbe3f64fc03c5c2d0ef64f0450b5b0000c4697"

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

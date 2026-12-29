cask "jynx" do
  version "1.9.6"
  sha256 "309d230b95aac6a7711d5ca115bdd47b1fa01775796f6fd0586f16e0bebdce7b"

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

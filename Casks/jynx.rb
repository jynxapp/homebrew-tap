cask "jynx" do
  version "1.5.0"
  sha256 "2bd211b46943ce0d9a79b58a92a649b6176cf105779d7581fba241217783ac9c"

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

  caveats <<~EOS
    Until Apple Developer ID notarization is enabled, install with:
      brew install --cask --no-quarantine jynxapp/tap/jynx
    Or remove macOS quarantine after installing:
      xattr -dr com.apple.quarantine "/Applications/Jynx Mac.app"
  EOS
end

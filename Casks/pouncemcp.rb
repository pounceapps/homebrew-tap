cask "pouncemcp" do
  version "0.10.4"
  sha256 "dec1e93dfbf2179ecd4b9573001bf05d24e16f01a3b901b69bf0c5244302dc54"

  url "https://github.com/pounceapps/downloads/releases/download/pouncemcp-v#{version}/PounceMCP-#{version}.dmg"
  name "PounceMCP"
  desc "Menu bar MCP server giving AI agents careful access to Mail, Calendar and more"
  homepage "https://pouncemcp.com"

  # Kept here, not hand-added to the tap: release.sh regenerates the cask from
  # this template on every release, so anything edited straight in the tap is
  # silently overwritten.
  livecheck do
    url "https://github.com/pounceapps/downloads/releases.atom"
    regex(/pouncemcp-v(\d+(?:\.\d+)+)/i)
  end

  auto_updates false
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "PounceMCP.app"

  # A running copy holds the MCP port; quit it so upgrades and uninstalls
  # don't leave the old server behind.
  uninstall quit: "com.pounceapps.pouncemcp"

  zap trash: [
    "~/Library/Application Support/PounceMCP",
    "~/Library/Preferences/com.pounceapps.pouncemcp.plist",
    "~/Library/Application Support/PounceMail",
    "~/Library/Preferences/com.pounceapps.pouncemail.plist",
  ]
end

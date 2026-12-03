cask "pouncemcp" do
  version "0.10.2"
  sha256 "074a84225662e7803f759604828bf56e8734a418c45f11b9b5f2186b2a7ab22f"

  url "https://github.com/pounceapps/downloads/releases/download/pouncemcp-v#{version}/PounceMCP-#{version}.dmg"
  name "PounceMCP"
  desc "Menu bar MCP server for Apple Mail and Calendar, for Claude, Codex and other agents"
  homepage "https://pounceapps.com/pouncemcp"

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

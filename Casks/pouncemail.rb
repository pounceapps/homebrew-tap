cask "pouncemail" do
  version "0.1.0"
  sha256 "904399b97854c12c26b5bc188ca4c2dd77c9c5b9e25464a5b9a56269bf28e162"

  url "https://github.com/pounceapps/downloads/releases/download/pouncemail-v#{version}/PounceMail-#{version}.dmg"
  name "PounceMail"
  desc "Menu bar app that lets AI assistants use Apple Mail and Calendar over MCP"
  homepage "https://pounceapps.com"

  auto_updates false

  # Kept here, not hand-added to the tap: release.sh regenerates the cask from
  # this template on every release, so anything edited straight in the tap is
  # silently overwritten.
  livecheck do
    url "https://github.com/pounceapps/downloads/releases.atom"
    regex(/pouncemail-v(\d+(?:\.\d+)+)/i)
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "PounceMail.app"

  # A running copy holds the MCP port; quit it so upgrades and uninstalls
  # don't leave the old server behind.
  uninstall quit: "com.pounceapps.pouncemail"

  zap trash: [
    "~/Library/Application Support/PounceMail",
    "~/Library/Preferences/com.pounceapps.pouncemail.plist",
  ]
end

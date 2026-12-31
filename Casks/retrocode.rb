cask "retrocode" do
  version "1.4.4"
  sha256 "7a949280f864a7884ed3e0999bdaf75fe5ebe59c48e89dd17af8a541a6120a94"

  url "https://github.com/pounceapps/downloads/releases/download/retrocode-v#{version}/RetroCode-#{version}.dmg"
  name "RetroCode"
  desc "Retro desktop IDE — 8-bit Assembly & TRS-80 BASIC with a modern editor and AI"
  homepage "https://pounceapps.com/retrocode"

  auto_updates false
  depends_on macos: :monterey

  app "RetroCode.app"

  zap trash: [
    "~/Library/Application Support/com.pounceapps.retrocode",
    "~/Library/Preferences/com.pounceapps.retrocode.plist",
    "~/Library/Saved Application State/com.pounceapps.retrocode.savedState",
  ]
end

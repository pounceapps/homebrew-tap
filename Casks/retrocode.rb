cask "retrocode" do
  version "2.5.0"
  sha256 "c3e4172fdc4fc6cc5d33d780de4d5a67422bd9b14b5435207ffdc22cd74a9c85"

  url "https://github.com/pounceapps/downloads/releases/download/retrocode-v#{version}/RetroCode-#{version}.dmg"
  name "RetroCode"
  desc "Learn retro coding: 1980s BASIC and 8-bit assembly, with a free on-device AI helper"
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

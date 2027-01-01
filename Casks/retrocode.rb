cask "retrocode" do
  version "2.0.0"
  sha256 "28837009cbce7205857818cf5d980bb4a91730e4c60e58c3e4da31d73646bb94"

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

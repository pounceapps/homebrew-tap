cask "retrocode" do
  version "2.5.2"
  sha256 "125db5cb1986f0e9e3a3d4d27f95e708431e9ccba2b003cc4ed26ceb5ae86ea0"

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

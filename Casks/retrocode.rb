cask "retrocode" do
  version "2.6.1"
  sha256 "41281f35519cd17f3f4cfdbcfb850bbc5bca692b0740dcf58d8da8dc8b2f010f"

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

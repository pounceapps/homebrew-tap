cask "retrocode" do
  version "2.4.0"
  sha256 "0ca6f6b5dda9bbb9f8e25c60a8769b73e152343f96bf6501ef67153f082abcfc"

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

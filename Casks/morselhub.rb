cask "morselhub" do
  version "1.2.3"
  sha256 "2df3c3e97377af7e714023d656d61f4de09841b03af1421c7e62d4a7e8750a67"

  url "https://github.com/pounceapps/downloads/releases/download/morselhub-v#{version}/MorselHub-#{version}.dmg"
  name "MorselHub"
  desc "AI message hub — connects iMessage, RetroCode & webhooks to Claude"
  homepage "https://pounceapps.com/morselhub"

  deprecate! date: "2027-01-01", because: :discontinued

  auto_updates false
  depends_on macos: :monterey

  app "MorselHub.app"

  zap trash: [
    "~/Library/Application Support/com.pounceapps.morselhub",
    "~/Library/Preferences/com.pounceapps.morselhub.plist",
    "~/Library/Saved Application State/com.pounceapps.morselhub.savedState",
  ]
end

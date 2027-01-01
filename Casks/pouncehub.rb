# The Homebrew cask for PounceHub (a template: scripts/release-mac.sh fills in 0.2.4 and a21b1af7ef77175cfb69bfd22840187468c2c831d565f46fb8b6a0b8d17993c9
# and writes dist/pouncehub.rb; scripts/publish.sh pushes it to pounceapps/homebrew-tap).
#   brew install --cask pounceapps/tap/pouncehub
cask "pouncehub" do
  version "0.2.4"
  sha256 "a21b1af7ef77175cfb69bfd22840187468c2c831d565f46fb8b6a0b8d17993c9"

  url "https://github.com/pounceapps/downloads/releases/download/pouncehub-v#{version}/PounceHub-#{version}.dmg"
  name "PounceHub"
  desc "One menu bar paw for all PounceApps: launchers and hosted menus"
  homepage "https://github.com/pounceapps/downloads"

  livecheck do
    url "https://github.com/pounceapps/downloads/releases.atom"
    regex(/pouncehub-v(\d+(?:\.\d+)+)/i)
  end

  auto_updates false
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "PounceHub.app"

  uninstall quit:       "com.pounceapps.pouncehub",
            login_item: "PounceHub"

  zap trash: "~/Library/Preferences/com.pounceapps.pouncehub.plist"
end

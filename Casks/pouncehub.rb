# The Homebrew cask for PounceHub (a template: scripts/release-mac.sh fills in 0.1.0 and 7fa3019915e35eb943cf12af87f6286b4eed88e0bc3ea86c444c2a52fde7e34c
# and writes dist/pouncehub.rb; scripts/publish.sh pushes it to pounceapps/homebrew-tap).
#   brew install --cask pounceapps/tap/pouncehub
cask "pouncehub" do
  version "0.1.0"
  sha256 "7fa3019915e35eb943cf12af87f6286b4eed88e0bc3ea86c444c2a52fde7e34c"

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

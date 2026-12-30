# The Homebrew cask for PounceHub (a template: scripts/release-mac.sh fills in 0.2.1 and 8607074ca5799f2462beee262f3de2f4eb66090a1a77817774ea3dbb202a68bc
# and writes dist/pouncehub.rb; scripts/publish.sh pushes it to pounceapps/homebrew-tap).
#   brew install --cask pounceapps/tap/pouncehub
cask "pouncehub" do
  version "0.2.1"
  sha256 "8607074ca5799f2462beee262f3de2f4eb66090a1a77817774ea3dbb202a68bc"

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

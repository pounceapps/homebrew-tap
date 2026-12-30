# The Homebrew cask for PounceAccounts (a template: scripts/release-mac.sh fills in 0.1.0 and 494cd6704ec7905f800ac959435f8740ebed62cbcf96469949d83a6eeeb2a15e
# and writes dist/pounceaccounts.rb; scripts/publish.sh pushes it to pounceapps/homebrew-tap).
#   brew install --cask pounceapps/tap/pounceaccounts
cask "pounceaccounts" do
  version "0.1.0"
  sha256 "494cd6704ec7905f800ac959435f8740ebed62cbcf96469949d83a6eeeb2a15e"

  url "https://github.com/pounceapps/downloads/releases/download/pounceaccounts-v#{version}/PounceAccounts-#{version}.dmg"
  name "PounceAccounts"
  desc "Open Claude Desktop and ChatGPT side by side, signed in to different accounts"
  homepage "https://github.com/pounceapps/downloads"

  livecheck do
    url "https://github.com/pounceapps/downloads/releases.atom"
    regex(/pounceaccounts-v(\d+(?:\.\d+)+)/i)
  end

  auto_updates false
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "PounceAccounts.app"

  uninstall quit:       "com.pounceapps.pounceaccounts",
            login_item: "PounceAccounts"

  zap trash: [
    "~/Library/Application Support/PounceAccounts",
    "~/Library/Preferences/com.pounceapps.pounceaccounts.plist",
  ]
end

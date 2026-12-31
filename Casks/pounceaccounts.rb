# The Homebrew cask for PounceAccounts (a template: scripts/release-mac.sh fills in 0.3.0 and ec8fabe3c0994d968051da1b6a191c9236a0f6cdd6fd9249b887edd6671e79df
# and writes dist/pounceaccounts.rb; scripts/publish.sh pushes it to pounceapps/homebrew-tap).
#   brew install --cask pounceapps/tap/pounceaccounts
cask "pounceaccounts" do
  version "0.3.0"
  sha256 "ec8fabe3c0994d968051da1b6a191c9236a0f6cdd6fd9249b887edd6671e79df"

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

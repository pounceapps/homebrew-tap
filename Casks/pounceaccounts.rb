# The Homebrew cask for PounceAccounts (a template: scripts/release-mac.sh fills in 0.2.3 and 620a69dcae1b4aef9177ac49ed5bd74ee8067c489d56a9d59701c27b4615b5c3
# and writes dist/pounceaccounts.rb; scripts/publish.sh pushes it to pounceapps/homebrew-tap).
#   brew install --cask pounceapps/tap/pounceaccounts
cask "pounceaccounts" do
  version "0.2.3"
  sha256 "620a69dcae1b4aef9177ac49ed5bd74ee8067c489d56a9d59701c27b4615b5c3"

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

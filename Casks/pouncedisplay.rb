# The Homebrew cask for PounceDisplay (a template: scripts/release-mac.sh fills in 0.2.1 and 4dffec38b4e7e4357e04bc513a026a083244d5274c0454d22d6bb6c637f15668
# and writes dist/pouncedisplay.rb; scripts/publish.sh pushes it to pounceapps/homebrew-tap).
#   brew install --cask pounceapps/tap/pouncedisplay
cask "pouncedisplay" do
  version "0.2.1"
  sha256 "4dffec38b4e7e4357e04bc513a026a083244d5274c0454d22d6bb6c637f15668"

  url "https://github.com/pounceapps/downloads/releases/download/pouncedisplay-v#{version}/PounceDisplay-#{version}.dmg"
  name "PounceDisplay"
  desc "Menu bar app to switch monitor inputs and set brightness and volume over DDC"
  homepage "https://github.com/pounceapps/downloads"

  livecheck do
    url "https://github.com/pounceapps/downloads/releases.atom"
    regex(/pouncedisplay-v(\d+(?:\.\d+)+)/i)
  end

  auto_updates false
  # m1ddc talks DDC/CI, which needs Apple silicon.
  depends_on arch: :arm64
  depends_on macos: :ventura
  depends_on formula: "m1ddc"

  app "PounceDisplay.app"

  uninstall quit:       "com.pounceapps.pouncedisplay",
            login_item: "PounceDisplay"

  zap trash: "~/Library/Preferences/com.pounceapps.pouncedisplay.plist"
end

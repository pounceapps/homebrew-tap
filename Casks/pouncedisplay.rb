# The Homebrew cask for PounceDisplay (a template: scripts/release-mac.sh fills in 0.2.2 and 584854096723db79af0ea35e7a9197240d5191da8ec5ac433c944f65c61bc8a5
# and writes dist/pouncedisplay.rb; scripts/publish.sh pushes it to pounceapps/homebrew-tap).
#   brew install --cask pounceapps/tap/pouncedisplay
cask "pouncedisplay" do
  version "0.2.2"
  sha256 "584854096723db79af0ea35e7a9197240d5191da8ec5ac433c944f65c61bc8a5"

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

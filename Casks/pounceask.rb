# The Homebrew cask for PounceAsk (a template: scripts/release-pounceask.sh fills in 0.3.0 and a27a5e7893f9d771a68069cf9c802d608880760bd643abf9e69db1aaa168f711 and
# pushes it to pounceapps/homebrew-tap). Kept here, not hand-edited in the tap: each release rewrites it.
#   brew install --cask pounceapps/tap/pounceask
cask "pounceask" do
  version "0.3.0"
  sha256 "a27a5e7893f9d771a68069cf9c802d608880760bd643abf9e69db1aaa168f711"

  url "https://github.com/pounceapps/downloads/releases/download/pounceask-v#{version}/PounceAsk-#{version}.dmg"
  name "PounceAsk"
  desc "Ask questions about your Mac, answered on device by Apple Intelligence"
  homepage "https://github.com/pounceapps/downloads"

  livecheck do
    url "https://github.com/pounceapps/downloads/releases.atom"
    regex(/pounceask-v(\d+(?:\.\d+)+)/i)
  end

  auto_updates false
  # Apple Intelligence: Apple silicon and macOS 26
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "PounceAsk.app"

  uninstall quit: "com.pounceapps.pounceask"

  zap trash: [
    "~/Library/Application Support/PounceAsk",
    "~/Library/Preferences/com.pounceapps.pounceask.plist",
  ]
end

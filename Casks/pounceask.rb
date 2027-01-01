# The Homebrew cask for PounceAsk (a template: scripts/release-pounceask.sh fills in 0.3.3 and a0e5229f9f7946432b9a8900f750fc4708952e0494a18f19a2d30caadbc792be and
# pushes it to pounceapps/homebrew-tap). Kept here, not hand-edited in the tap: each release rewrites it.
#   brew install --cask pounceapps/tap/pounceask
cask "pounceask" do
  version "0.3.3"
  sha256 "a0e5229f9f7946432b9a8900f750fc4708952e0494a18f19a2d30caadbc792be"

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

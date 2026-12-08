# The Homebrew cask for PounceAsk (a template: scripts/release-pounceask.sh fills in 0.2.0 and 96290d5e9b9ab448b82777b3d3919ff0c1997d78a883c2d37ae7122a07332d62 and
# pushes it to pounceapps/homebrew-tap). Kept here, not hand-edited in the tap: each release rewrites it.
#   brew install --cask pounceapps/tap/pounceask
cask "pounceask" do
  version "0.2.0"
  sha256 "96290d5e9b9ab448b82777b3d3919ff0c1997d78a883c2d37ae7122a07332d62"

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

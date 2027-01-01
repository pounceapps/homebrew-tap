# The Homebrew cask for PounceAgent, from scripts/release-mac.sh in pounceapps/pounceagent.
#   brew install --cask pounceapps/tap/pounceagent
cask "pounceagent" do
  version "0.1.0"
  sha256 "d51d153cd2c45040a07b7c0ee6dfdc0b9660eea6323f295920c8071b32f83d93"

  url "https://github.com/pounceapps/downloads/releases/download/pounceagent-v#{version}/PounceAgent-#{version}.dmg",
      verified: "github.com/pounceapps/downloads/"
  name "PounceAgent"
  desc "Home hub, console and approvals for your AI agents"
  homepage "https://pounceagent.com/"

  depends_on macos: :ventura

  app "PounceAgent.app"

  uninstall launchctl: [
              "com.pounceapps.pounceagent.app",
              "com.pounceapps.pounceagent.host",
              "com.pounceapps.pounceagent.link",
              "com.pounceapps.pounceagent.localhub",
            ],
            quit:      "com.pounceapps.pounceagent.mac"

  zap trash: [
    "~/Library/Application Support/PounceAgent",
    "~/Library/LaunchAgents/com.pounceapps.pounceagent.*.plist",
    "~/Library/Logs/PounceAgent",
  ]
end

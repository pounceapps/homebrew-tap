cask "pouncesql" do
  version "0.4.4"
  sha256 "2853a8f5f105fece55397d0ee86475e5bc4392da0eac26f5884560a5047e39ab"

  url "https://github.com/pounceapps/downloads/releases/download/pouncesql-v#{version}/PounceSQL-#{version}.dmg"
  name "PounceSQL"
  desc "Native macOS SQL client for Azure SQL, SQL Server, PostgreSQL & SQLite with AI + MCP"
  homepage "https://pouncesql.com"

  auto_updates false

  # Kept here, not hand-added to the tap: release.sh regenerates the cask from
  # this template on every release, so anything edited straight in the tap is
  # silently overwritten.
  livecheck do
    url "https://github.com/pounceapps/downloads/releases.atom"
    # brew livecheck rewrites this feed URL to the repo and uses the Git
    # strategy, so the regex is matched against TAG names. PounceSQL's history
    # is tagged bare (v0.3.118) while release.sh now tags pouncesql-v<ver>;
    # match either, anchored so the other apps' tags in this shared repo don't
    # get picked up.
    regex(/\A(?:pouncesql-)?v(\d+(?:\.\d+)+)\z/i)
  end

  depends_on macos: :ventura

  app "PounceSQL.app"

  zap trash: [
    "~/Library/Application Support/PounceSQL",
    "~/Library/Preferences/com.pounceapps.pouncesql.plist",
  ]
end

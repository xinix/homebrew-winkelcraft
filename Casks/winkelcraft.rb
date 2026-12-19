# Homebrew cask, published to the xinix/homebrew-winkelcraft tap by the release workflow, which
# fills in the version and checksums. Install: brew install --cask xinix/winkelcraft/winkelcraft
cask "winkelcraft" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.1"
  sha256 arm:   "d1d9252eba735043aaec3ede96d2a8012092465762f2b4958469517ad54df2e2",
         intel: "628a2c3ed32b9b340c0ae03e62e19093ceaaa6400646de9f526136d4eb9dbf13"

  url "https://github.com/xinix/winkelcraft-releases/releases/download/v#{version}/winkelcraft-#{version}-mac-#{arch}.dmg",
      verified: "github.com/xinix/winkelcraft-releases/"
  name "Winkelcraft"
  desc "Record miniature painting recipes with your webcam"
  homepage "https://winkelcraft.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself.
  auto_updates true
  depends_on macos: ">= :monterey"

  app "Winkelcraft.app"

  # Recipes in ~/Winkelcraft are the painter's own work and are never removed.
  zap trash: [
    "~/Library/Application Support/Winkelcraft",
    "~/Library/Logs/Winkelcraft",
    "~/Library/Preferences/com.xinix.winkelcraft.plist",
    "~/Library/Saved Application State/com.xinix.winkelcraft.savedState",
  ]
end

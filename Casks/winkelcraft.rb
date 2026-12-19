# Homebrew cask, published to the xinix/homebrew-winkelcraft tap by the release workflow, which
# fills in the version and checksums. Install: brew install --cask xinix/winkelcraft/winkelcraft
cask "winkelcraft" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.0"
  sha256 arm:   "f6e93b36e39e62c56ab427a526518cdd1598d65fd911b6f9cbd8cc548ed0d544",
         intel: "19f19fcd89e8359c1d0a1f1a0120a6883ce3c58b56fa078575adb265683a6f78"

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

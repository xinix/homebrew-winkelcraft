# Homebrew cask, published to the xinix/homebrew-winkelcraft tap by the release workflow, which
# fills in the version and checksums. Install: brew install --cask xinix/winkelcraft/winkelcraft
cask "winkelcraft" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.2"
  sha256 arm:   "d4cdc6035a22170d8b8f080f700d4c03bb7b08df3fcde89449970ecf226a4e0a",
         intel: "845539fdc603a18fa15ed5f4e0f20fcaa9f0259d7dffaadee8f3a5c217adc6a9"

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

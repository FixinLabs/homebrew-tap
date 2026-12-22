# Written by each Still Hummin’ release (FixinLabs/StillHummin, scripts/ci/homebrew-tap.sh). Changes made here are
# overwritten by the next one.
cask "stillhummin" do
  arch arm: "arm64", intel: "x64"

  version "2.2.0"
  sha256 arm:   "0f2d0034c59e7e6ac83e1038bf751cfb110d51ebed240d590be3ab5eb7651ac9",
         intel: "7263b74d0e37d61b284b67afa1e8c887b74de1def3e9190896f6b824a51d2bc4"

  url "https://downloads.fixinlabs.com/stillhummin/#{version}/stillhummin-osx-#{arch}.dmg"
  name "Still Hummin’"
  desc "Quietly keeps your machine awake and active"
  homepage "https://www.fixinlabs.com/"

  livecheck do
    url "https://downloads.fixinlabs.com/stillhummin/versions.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  depends_on macos: :monterey

  app "StillHummin.app"

  # Only quit: an upgrade runs this too, and must keep the user's "Launch at login" entry.
  uninstall quit: "com.fixinlabs.stillhummin"

  zap trash: [
    "~/Library/Application Support/Fixin Labs/StillHummin",
    "~/Library/LaunchAgents/com.fixinlabs.stillhummin.plist",
  ]

  caveats <<~EOS
    Still Hummin’ lives in the menu bar. To keep your Mac active, and not only awake, it needs
    System Settings > Privacy & Security > Accessibility, which it asks for on first use.
  EOS
end

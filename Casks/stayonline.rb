# Written by each Stay Online release (FixinLabs/StayOnline, scripts/ci/homebrew-tap.sh). Changes made here are
# overwritten by the next one.
cask "stayonline" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "38324bebc03bc931f5fa965fa459c8a1d3bc195b56913c3cc8bda0b3f734ae85",
         intel: "74c222245a22365fb1d4a9511c0ad530c708bf036d97e18c53362f520b9b50fd"

  url "https://downloads.fixinlabs.com/stayonline/#{version}/StayOnline-macos-#{arch}.dmg"
  name "Stay Online"
  desc "Keeps your computer awake and your chat status active"
  homepage "https://www.fixinlabs.com/"

  livecheck do
    url "https://downloads.fixinlabs.com/stayonline/versions.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  depends_on macos: :monterey

  app "Stay Online.app"

  # Only quit: an upgrade runs this too, and must keep the user's "Launch at login" entry.
  uninstall quit: "com.fixinlabs.stayonline"

  zap trash: [
    "~/Library/Application Support/Fixin Labs/Stay Online",
    "~/Library/LaunchAgents/com.fixinlabs.stayonline.plist",
  ]

  caveats <<~EOS
    Stay Online lives in the menu bar. To look active in Teams and similar apps it needs
    System Settings > Privacy & Security > Accessibility, which it asks for on first use.
  EOS
end

# Written by each Still Hummin’ release (FixinLabs/StillHummin, scripts/ci/homebrew-tap.sh). Changes made here are
# overwritten by the next one.
cask "stillhummin" do
  arch arm: "arm64", intel: "x64"

  version "2.3.0"
  sha256 arm:   "c1f88ead2b960d69638f032fdf9b6f2420d5091bd9801993fba4307e8738cc67",
         intel: "99b7bdfc14d1629fbb45462f402f267aea0096dc15d06d2ae0f28cafdb4c0c5e"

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

# Written by each Still Hummin’ release (FixinLabs/StillHummin, scripts/ci/homebrew-tap.sh). Changes made here are
# overwritten by the next one.
cask "stillhummin" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0"
  sha256 arm:   "0ca19dfca182cab3042085f3bdd421464150963b7ba2303921ab4909b3fddff3",
         intel: "384e69b264e7dc0faf7cceafd560ecacb4aee0d48fdb1d051cd560c50c617907"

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

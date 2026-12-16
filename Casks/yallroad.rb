# Written by each Y’all Road release. Changes made here are overwritten by the next one.
cask "yallroad" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "44987e857f769d09e88d5bb7e3c8be58a3d59034bcfa827865059d063da0fc5a",
         intel: "5fb57d248d07ea5f100904a8350d8da2763ccb14b191a2f50f7fd821df5e1120"

  url "https://downloads.yallroad.com/yallroad/#{version}/yallroad-osx-#{arch}.dmg"
  name "Y’all Road"
  desc "Compare and merge files, folders and tables"
  homepage "https://yallroad.com/"

  livecheck do
    skip "Updated by each release"
  end

  depends_on macos: :monterey

  app "YallRoad.app"
  binary "#{appdir}/YallRoad.app/Contents/MacOS/yallroad"
  binary "#{appdir}/YallRoad.app/Contents/MacOS/yallroad", target: "yr"
  binary "#{appdir}/YallRoad.app/Contents/MacOS/yallroad", target: "yre"
  binary "#{appdir}/YallRoad.app/Contents/MacOS/yallroad", target: "yrt"

  caveats <<~EOS
    The desktop and terminal apps run as a 7-day trial and then need a license:
      https://yallroad.com/pricing
    The yallroad command line is free.

    Homebrew can't undo what you turn on in the app. Before you uninstall, run:
      yallroad integrate uninstall
      yallroad git uninstall
      yallroad agents skill uninstall
  EOS
end

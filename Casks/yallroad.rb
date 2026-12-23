# Written by each Y’all Road release. Changes made here are overwritten by the next one.
cask "yallroad" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "bd4002cf2bf5ad1e3364b1bc1fdf046b72b72bc230929c12fcccfac31721ccc6",
         intel: "f187a75e95596d72fc56579b4c3b426f0f55c8bbd198185bf837d8a94c0df0ea"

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

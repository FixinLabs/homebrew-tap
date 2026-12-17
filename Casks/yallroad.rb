# Written by each Y’all Road release. Changes made here are overwritten by the next one.
cask "yallroad" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "d2559b2247de616c426956af5d88bdbe8a66ee1f9b02d9046e36bdad8cdbad1e",
         intel: "ac7326be9ae8945cc68476287f64df13adc1b09e9242c26e9e6dd987574381fc"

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

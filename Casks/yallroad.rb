# Written by each Y’all Road release. Changes made here are overwritten by the next one.
cask "yallroad" do
  arch arm: "arm64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "fe6846dfed18469a7b163828d647d3f43bbe166aeef567368418b21e26e5ff4a",
         intel: "c690c1a46697ae47afbac782e8eb5fe048ed417f14048c66fa7a5dc8b5b67424"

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

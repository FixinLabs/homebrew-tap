# Written by each RegexCraft release. Changes made here are overwritten by the next one.
cask "regexcraft" do
  arch arm: "arm64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "8411b4b73c11738288b7a5964d1fac0222bd17e1ad328e6749f6b17f8a30e96f",
         intel: "f16035fdcaccc4e2c0dbaf45052963d596512534151e7ae67bdc9af6d1bd6db5"

  url "https://downloads.regexcraft.com/regexcraft/#{version}/RegexCraft-osx-#{arch}.dmg"
  name "RegexCraft"
  desc "Regular expression workbench"
  homepage "https://regexcraft.com/"

  livecheck do
    skip "Updated by each release"
  end

  depends_on macos: :sequoia

  app "RegexCraft.app"

  caveats <<~EOS
    RegexCraft needs a license: https://regexcraft.com/pricing/
  EOS
end

# Written by each Sorting Gate release. Changes made here are overwritten by the next one.
cask "sortinggate" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "568d13fb80c6c0954fac4114cf2e2d027b267c60b5c78a78c5dff575f562b21a",
         intel: "24b99ddcfbb2d06f35d22a45e0d4519b0ec060d3e0024ed1948f5958e22263a3"

  url "https://downloads.fixinlabs.com/sortinggate/#{version}/SortingGate-macos-#{arch}.dmg"
  name "Sorting Gate"
  desc "Manage the certificates that Java trusts"
  homepage "https://sortinggate.com/"

  livecheck do
    skip "Updated by each release"
  end

  depends_on macos: :monterey

  app "SortingGate.app"

  caveats <<~EOS
    Sorting Gate needs a license:
      https://sortinggate.com/pricing
  EOS
end

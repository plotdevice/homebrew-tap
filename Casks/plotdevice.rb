cask "plotdevice" do
  version "2.0.0rc2"
  sha256 "48f356b3f5d8a91f68d5e4f581762405a69ae5a9f3138854f7444f69398a1bd3"

  url "https://github.com/plotdevice/plotdevice/releases/download/v#{version}/PlotDevice_app-#{version}.zip",
      verified: "github.com/plotdevice/plotdevice/"
  name "PlotDevice"
  desc "Create two-dimensional graphics and animations with code"
  homepage "https://plotdevice.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "PlotDevice.app"
  binary "#{appdir}/PlotDevice.app/Contents/SharedSupport/plotdevice"

  zap trash: [
    "~/Library/Application Support/PlotDevice",
    "~/Library/Caches/PlotDevice",
    "~/Library/Preferences/io.plotdevice.PlotDevice.plist",
    "~/Library/Saved Application State/io.plotdevice.PlotDevice.savedState",
  ]
end

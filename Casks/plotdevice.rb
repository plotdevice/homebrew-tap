cask "plotdevice" do
  version "2.0.1"
  sha256 "1ca2115f054389f13dcd036ea1cfd08e7a6db599860fecee311a7d7f892a9b22"

  url "https://github.com/plotdevice/plotdevice/releases/download/v#{version}/PlotDevice_app-#{version}.zip"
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

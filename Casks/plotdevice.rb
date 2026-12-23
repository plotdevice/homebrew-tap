cask "plotdevice" do
  version "2.0.0"
  sha256 "c96ab95e622b85bcd2803c0137041dde52f1802634331a8d578e965dbc174c8f"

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

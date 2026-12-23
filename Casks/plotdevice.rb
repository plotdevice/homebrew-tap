cask "plotdevice" do
  version "2.0.0rc3"
  sha256 "92ccbddf0e396aa15b3fb897a6d3bce23a94dfe41367440dfd3337f44731c02b"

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

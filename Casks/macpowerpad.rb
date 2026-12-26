cask "macpowerpad" do
  version "1.1.0"
  sha256 "6759d0dc1f65bbaec406b825e7cd0c667ff3472ddd8d3b3322ff98201267578a"

  url "https://github.com/cosmicsid004/MacPowerPad/releases/tag/v#{version}/MacPowerPad.zip"
  name "MacPowerPad"
  desc "Trackpad edge gestures, Scribble app launcher, and Radial Action Wheel"
  homepage "https://github.com/cosmicsid004/MacPowerPad"

  app "MacPowerPad.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MacPowerPad.app"]
  end

  zap trash: [
    "~/Library/Preferences/devplaceholder.KW3A6ZR3.MacPowerPad.plist",
  ]

  caveats <<~EOS
    On first launch, grant these permissions in System Settings → Privacy & Security:
      • Input Monitoring
      • Accessibility
      • Automation (Finder)
  EOS
end

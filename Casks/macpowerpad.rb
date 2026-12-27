cask "macpowerpad" do
  version "1.1.0"
  sha256 "6c7946bfdd6e2853d5f8b8588caa3cb1235de3415f5300b1c89483eccca7eec2"

  url "https://github.com/cosmicsid004/MacPowerPad/releases/download/v#{version}/MacPowerPad.zip"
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

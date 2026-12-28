cask "macpowerpad" do
  version "1.2.0"
  sha256 "0d8a9556be53b4be94a3f36a72bcc914c3d18cbf3c92fc6a001c994a2c1b3309"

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

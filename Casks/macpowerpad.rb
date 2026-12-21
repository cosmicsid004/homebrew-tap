cask "macpowerpad" do
  version "1.0.0"
  sha256 "373ca1cf79f4f6549e9f993a5eb1d75c6ca7b3683100cd80226062770d9aa59f"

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

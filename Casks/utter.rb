cask "utter" do
  version "3.0.2"
  sha256 "b2c1479ebeef2106cf14fffbafa50af8f0da4367b3a863e233db0773be198038"

  url "https://github.com/Ramnarayanan11/utter/releases/download/v#{version}/Utter-#{version}.dmg"
  name "Utter"
  desc "Private on-device voice-to-text"
  homepage "https://github.com/Ramnarayanan11/utter"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Utter.app"

  # Utter isn't notarized by Apple yet. This removes the "downloaded" mark so it opens
  # without the macOS warning. Remove this block once releases are notarized.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Utter.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Utter",
    "~/Library/Preferences/io.github.ramnarayanan11.utter.plist",
  ]
end

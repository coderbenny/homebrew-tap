cask "snapit" do
  version "1.0.0"
  sha256 "a7eb486e83efdbb6023f8ec755a8eb3cb24cb9587b4af306999bf599c843e63c"

  url "https://github.com/coderbenny/snap_PC/releases/download/v#{version}/Snapit-#{version}.dmg"
  name "Snapit"
  desc "Universal clipboard sync across your devices"
  homepage "https://snapit.ink"

  app "Snapit.app"

  # Snapit is self-signed (no Apple Developer ID). This removes the quarantine
  # flag macOS attaches to internet-downloaded apps so Gatekeeper doesn't
  # block it with an "app is damaged" error.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Snapit.app"]
  end

  uninstall quit: "ink.snapit.desktop"

  zap trash: [
    "~/Library/Application Support/Snapit",
    "~/Library/Preferences/ink.snapit.desktop.plist",
    "~/Library/Caches/ink.snapit.desktop",
  ]
end

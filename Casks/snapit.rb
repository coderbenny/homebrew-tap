cask "snapit" do
  version "1.0.0"
  sha256 "d1383794ddc792def6ab580c37c8602633589c0f43a38b20d4d2e5bc4b77f2fd"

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

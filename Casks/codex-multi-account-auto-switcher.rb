cask "codex-multi-account-auto-switcher" do
  arch arm: "arm64", intel: "x64"

  version "0.1.9"
  sha256 arm:   "b951ca9248e4ac1cd7e9daf1a8c69bae27338278b47dc4d252db4f4a2c94d905",
         intel: "1e3410fd1207caa577b9e3e522ee047ecd8eb7366cf8507cdb75bc1c247137e7"

  url "https://github.com/nbox/Codex-Multi-Account-Auto-Switcher/releases/download/v#{version}/codex-multi-account-auto-switcher-#{version}-macos-#{arch}.dmg"

  name "Codex Multi-Account Auto-Switcher"
  desc "Local account routing for Codex"
  homepage "https://github.com/nbox/Codex-Multi-Account-Auto-Switcher"

  depends_on macos: :tahoe

  app "Codex Multi-Account Auto-Switcher.app"
  binary "#{appdir}/Codex Multi-Account Auto-Switcher.app/Contents/Resources/codex-routerctl/codex-routerctl"

  postflight do
    target = Pathname(appdir) / "Codex Multi-Account Auto-Switcher.app"

    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", target],
                   sudo: !target.writable?
  end

  zap trash: [
    "~/Library/Application Support/Codex Multi-Account Auto-Switcher",
    "~/Library/Preferences/com.codexswitcher.desktop.plist",
    "~/Library/Saved Application State/com.codexswitcher.desktop.savedState",
    "~/Library/Logs/Codex Multi-Account Auto-Switcher",
  ]
end

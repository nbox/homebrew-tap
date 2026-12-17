cask "codex-multi-account-auto-switcher" do
  arch arm: "arm64", intel: "x64"

  version "0.1.17"
  sha256 arm:   "659c919a22e8ab708c92fc6294eee2dfb8fee84932135685372ef32d03469e59",
         intel: "448c658a68f3419d28e22b0cef86d74a3d2f7462122e5db88455a10f2e26a4f9"

  url "https://github.com/nbox/Codex-Multi-Account-Auto-Switcher/releases/download/v#{version}/codex-multi-account-auto-switcher-#{version}-macos-#{arch}.dmg"

  name "Codex Switcher"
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
    "~/Library/Application Support/Codex Switcher",
    # Keep cleanup compatible with releases that used the legacy display name.
    "~/Library/Application Support/Codex Multi-Account Auto-Switcher",
    "~/Library/Preferences/com.codexswitcher.desktop.plist",
    "~/Library/Saved Application State/com.codexswitcher.desktop.savedState",
    "~/Library/Logs/Codex Switcher",
    "~/Library/Logs/Codex Multi-Account Auto-Switcher",
  ]
end

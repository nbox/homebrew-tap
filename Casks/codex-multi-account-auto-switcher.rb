cask "codex-multi-account-auto-switcher" do
  arch arm: "arm64", intel: "x64"

  version "0.1.16"
  sha256 arm:   "c3f5db844acaa744e57ab20d86f0fa5a86e022d9c77797c3a8467ced11a3bf0c",
         intel: "574d4b446dc2e536e368222c00a72a717c0260c49dc9206f9061af7f10915899"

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

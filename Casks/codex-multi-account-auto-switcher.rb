cask "codex-multi-account-auto-switcher" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "b08a90efcfa5a861dd8106e0f8339a9b5b71dda149789130aff92279e593a82c",
         intel: "ca0caf48b5e8600a3f43b178bdcfbcf01796923a309ba8d144509849a565523f"

  url "https://github.com/nbox/Codex-Multi-Account-Auto-Switcher/releases/download/v#{version}/codex-multi-account-auto-switcher-#{version}-macos-#{arch}.dmg"

  name "Codex Multi-Account Auto-Switcher"
  desc "Local account routing for Codex"
  homepage "https://github.com/nbox/Codex-Multi-Account-Auto-Switcher"

  depends_on macos: ">= :tahoe"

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

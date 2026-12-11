cask "codex-multi-account-auto-switcher" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "7cc3108fc719bf0da4f044da5ba2dbdb6583f886d0a7a94e93e7bfc0cac7b17a",
         intel: "0b426e3386b9981fa354e581155437dbb0c37673724699b076aec6ab79b6f280"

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

cask "dock-utils" do
  version "2.5.0"
  sha256 "e05918e9d916c137cd322ef8fdce89d51bb0a7b50ba65477700d4fbf07404f1c"

  url "https://github.com/kovacsgellert/dock-utils-mac/releases/download/#{version}/dock-utils-#{version}-macos-universal.dmg"
  name "DockUtils"
  desc "Dock number shortcuts, Dock clones and a Dock replacement"
  homepage "https://github.com/kovacsgellert/dock-utils-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "DockUtils.app"

  zap trash: [
    "~/.config/dock-shortcuts",
    "~/.config/dock-utils",
    "~/Library/Application Support/com.kovacsgellert.dock-utils",
    "~/Library/Application Support/DockUtils",
    "~/Library/LaunchAgents/com.kovacsgellert.dock-shortcuts.plist",
    "~/Library/LaunchAgents/com.kovacsgellert.dock-utils.plist",
  ]

  caveats do
    <<~EOS
      DockUtils needs Accessibility permission:
        System Settings → Privacy & Security → Accessibility.
      The app is not notarized, so Gatekeeper blocks the first launch:
      open it once, then System Settings → Privacy & Security →
      Open Anyway (macOS 15+), or right-click → Open (macOS 14).
      Coming from DockShortcuts: grant Accessibility to DockUtils, then
      remove the old DockShortcuts entry there.
    EOS
  end
end

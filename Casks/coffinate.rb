cask "coffinate" do
  version "0.5.4"
  sha256 "d1ded88dbc423d77bfc1c883c6796ba5e3f70d379a0dbae592777850d8835577"

  url "https://github.com/diegobit/coffinate/releases/download/v#{version}/Coffinate-v#{version}-arm64.zip"
  name "Coffinate"
  desc "Keep your Mac awake from the menu bar"
  homepage "https://github.com/diegobit/coffinate"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Coffinate.app"
  binary "#{appdir}/Coffinate.app/Contents/MacOS/coffinate"

  uninstall quit: "com.diegobit.coffinate"

  zap trash: "~/Library/Application Support/Coffinate/settings.json"

  caveats <<~EOS
    Coffinate requires macOS 14.4 or later on Apple silicon.
    Before uninstalling, Disconnect Claude Code and Codex in Settings,
    turn off Night Shift and closed-lid mode, then quit Coffinate.
    If you installed helpers, run this before removing the app and retry on error:
      "#{appdir}/Coffinate.app/Contents/Resources/setup.sh" --remove
    Uninstall leaves hooks and helpers in place. Zap only removes settings.json.
    The app is ad-hoc signed. If Gatekeeper blocks the first launch, run
      xattr -cr "#{appdir}/Coffinate.app"
  EOS
end

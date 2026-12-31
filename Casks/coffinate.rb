cask "coffinate" do
  version "0.5.0"
  sha256 "ac9a10e2f23198ee307bafe803d640320c37023392e22b6ea65ad3bbf5e8e9d2"

  url "https://github.com/diegobit/coffinate/releases/download/v#{version}/Coffinate-v#{version}-arm64.zip"
  name "Coffinate"
  desc "Keep your Mac awake from the menu bar"
  homepage "https://github.com/diegobit/coffinate"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Coffinate.app"
  binary "#{appdir}/Coffinate.app/Contents/MacOS/coffinate"

  uninstall quit: "com.diegobit.coffinate"

  zap trash: [
    "~/Library/Application Support/Coffinate",
    "~/Library/LaunchAgents/com.diegobit.coffinate.lid.plist",
  ]

  caveats <<~EOS
    Coffinate requires macOS 14.4 or later on Apple silicon.
    The app is ad-hoc signed. If Gatekeeper blocks the first launch, run
      xattr -cr #{appdir}/Coffinate.app
  EOS
end

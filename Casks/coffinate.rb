cask "coffinate" do
  version "0.4.0"
  sha256 "3a4341b81ebb74825b93df25e94be2c78c2aba89fe3fddfa587632d2ebe18800"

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
    Coffinate is ad-hoc signed (not notarized). If macOS Gatekeeper blocks it on first launch, run:
      xattr -cr #{appdir}/Coffinate.app
  EOS
end

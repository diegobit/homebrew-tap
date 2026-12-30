cask "coffinate" do
  version "0.1.0"
  sha256 "1163b4abbaeef5870c940e3b5704d153133d5bd268314854b0630638c8a1f49c"

  url "https://github.com/diegobit/coffinate/releases/download/v#{version}/Coffinate-v#{version}-arm64.zip"
  name "Coffinate"
  desc "Keep your Mac awake from the menu bar"
  homepage "https://github.com/diegobit/coffinate"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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

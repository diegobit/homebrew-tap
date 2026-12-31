cask "coffinate" do
  version "0.3.2"
  sha256 "23edd0f3bcfb2c31f23322c4823e24b2e91eba9b7732733763f400a2c364f4d0"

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

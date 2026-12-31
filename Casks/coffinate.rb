cask "coffinate" do
  version "0.3.1"
  sha256 "d20e4320d1dfbb09d6d7d2af581cd956838298c55351826c5037b3cc9462e2a5"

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

cask "astra" do
  version "0.1.144"
  sha256 "54ff4ef47cc806faac87c61ec6600b18ae13870350bb4ec96e222f0974aaa2c1"

  url "https://github.com/skylight-f/Astra/releases/download/#{version}/Astra-#{version}-arm64.dmg"
  name "Astra"
  desc "Local-first AI development workbench"
  homepage "https://github.com/skylight-f/Astra"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Astra.app"

  uninstall quit: "dev.hypha.astra"

  zap trash: [
    "~/Library/Application Support/Astra",
    "~/Library/Caches/dev.hypha.astra",
    "~/Library/Logs/Astra",
    "~/Library/Preferences/dev.hypha.astra.plist",
  ]
end

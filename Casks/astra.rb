cask "astra" do
  version "0.1.61"
  sha256 "e4442e429b845a28f0b60fe92d255ede42d404fd8d5f3ba173392277ef74964b"

  url "https://github.com/skylight-f/zeus/releases/download/skylight-v#{version}/Astra-#{version}-arm64.dmg"
  name "Astra"
  desc "Local-first AI development workbench"
  homepage "https://github.com/skylight-f/zeus"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Astra.app"

  uninstall quit: "dev.hypha.zeus"

  zap trash: [
    "~/Library/Application Support/Astra",
    "~/Library/Caches/dev.hypha.zeus",
    "~/Library/Logs/Astra",
    "~/Library/Preferences/dev.hypha.zeus.plist",
  ]
end

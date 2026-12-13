cask "astra" do
  version "0.1.63"
  sha256 "5c50ac20010a3f2d9b6f01f04aaaf8b31de70fc8c7bd3cb0d3944b58bf132bb2"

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

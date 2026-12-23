cask "astra" do
  version "0.1.147"
  sha256 "feaf0bcb0345ef2d904c83bf771070719cfe49dc076db82e538839547e4f972e"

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

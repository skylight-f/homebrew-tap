cask "astra" do
  version "0.1.76"
  sha256 "360498aa6d2bb50e89cf48fea7d9e56d4db801d28b6f9cffdc3aca5748505331"

  url "https://github.com/skylight-f/Astra/releases/download/skylight-v#{version}/Astra-#{version}-arm64.dmg"
  name "Astra"
  desc "Local-first AI development workbench"
  homepage "https://github.com/skylight-f/Astra"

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

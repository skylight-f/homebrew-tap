cask "astra" do
  version "0.1.138"
  sha256 "a0948fdec553d24f1cd7c1a53a96fd70ddbf0f6e367a1a674937b88e9f2a09eb"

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

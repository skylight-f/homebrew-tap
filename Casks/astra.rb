cask "astra" do
  version "0.1.79"
  sha256 "aa4c0c5b0ea91498e26e39e36d0de9facb8d41cd3f262104217552fdf6c70959"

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

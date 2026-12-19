cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.55"
  sha256 arm:   "adfdba9c739c46078585419cad688b5d78f457bbeb107b7ec1800227aa48b834",
         intel: "ffd183e7df781bd3eda6e1ec4d6bed94aec2e5fce10ed1179fd0ee1529df6494"

  url "https://github.com/skylight-f/AstraGit/releases/download/v#{version}/AstraGit-#{version}-#{arch}.dmg"
  name "AstraGit"
  desc "Git workbench with AI commit messages and multi-repository commits"
  homepage "https://github.com/skylight-f/AstraGit"

  depends_on macos: :ventura

  app "AstraGit.app"

  uninstall quit: "com.astragit.desktop"

  zap trash: [
    "~/Library/Application Support/AstraGit",
    "~/Library/Caches/com.astragit.desktop",
    "~/Library/Logs/AstraGit",
    "~/Library/Preferences/com.astragit.desktop.plist",
  ]
end

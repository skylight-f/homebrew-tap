cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.46"
  sha256 arm:   "bac91e37b45ac4669b0d01728a4dab616160fec1d100220a418f794374208443",
         intel: "132cfeb36bbc61b9d54ea6c090c5a27698d4a6547d2780cbf5c70652581b57b1"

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

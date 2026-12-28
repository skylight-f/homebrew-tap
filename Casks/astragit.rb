cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.64"
  sha256 arm:   "4b1ac10e9ee33824489d01dedd9d013e4d581a2bf0b485e0596a595df0c7dcab",
         intel: "ea2fdbd27a9f4750d286176efe6c216122a3ab1f59d5898221d3daf8a44805ac"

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

cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.57"
  sha256 arm:   "52cd1a4d79fe4f965f6642239bd8a70534efad96db8159c7a77da643e9e5ba26",
         intel: "62e5ec4372c0a878d8343bae83a8768c6250720e482e72001534d036ab599dfa"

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

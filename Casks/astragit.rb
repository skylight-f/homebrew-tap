cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.47"
  sha256 arm:   "388d805421630c9a6fe79a57262348c99caa5cc28f63120cbe8891c2926028c9",
         intel: "bd48a31212e9cd64163b56bb9331f05d37a0bca83b734a334082a0cd9a859edb"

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

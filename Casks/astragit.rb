cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.59"
  sha256 arm:   "046a8269fdd3dec75c3b5955f4dde617e3858c3c943bc2ab7430cb2520b7d8eb",
         intel: "5cb09b840e82dcab9b64021a87b151baa653b4714ea4d738a18d51a7db22f495"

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

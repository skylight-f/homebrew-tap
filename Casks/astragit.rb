cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.62"
  sha256 arm:   "247689656210508aaf00fe8a4fd737c6e6a5693ee11a32f5856fc4aced8646c0",
         intel: "f2e11f543dcb012470f6e8966b3e94957b1a9dbbbd5abf4a4030b2778691e5d0"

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

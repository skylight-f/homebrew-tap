cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.65"
  sha256 arm:   "76e6587c7390ba3008b25b0ba8f12ddcb4e79560c2eb8f0d6b988aab1243ce5d",
         intel: "54452e2825a55a6c6244f63db664d2f652bd0d584b095735991b37e6654113bd"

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

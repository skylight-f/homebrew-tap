cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.61"
  sha256 arm:   "d52f0c86a710502c46676520ea2871ad51a704689fb1c9e7bfeeb9ceea3b16db",
         intel: "eda683539aaa0613099ffb77b7100e2a9ec0fc747a9eb6d74793e64195de0f5f"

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

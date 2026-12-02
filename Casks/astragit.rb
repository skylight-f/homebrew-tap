cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.48"
  sha256 arm:   "106fc7749bc6206439aadb592f3a28c292100be7f00946610da543628f052fdf",
         intel: "386454a9ec289402035207a5389501ddca836784b8a334e3a01738d389584d3c"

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

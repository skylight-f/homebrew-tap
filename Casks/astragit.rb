cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.60"
  sha256 arm:   "e7850b19e9f600c3ecc3ef3d0e0016e5bb489d5bb76f669a4f3012816077da4d",
         intel: "37baf7841475be98d36fb61fb357712262ad2af30e82846c51df5ba7ca9cb93c"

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

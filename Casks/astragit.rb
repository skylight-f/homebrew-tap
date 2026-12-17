cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.51"
  sha256 arm:   "b202b943450a7757717e0ccad535997f39b13c98032723b3e249cb4ca0f057c2",
         intel: "4cc0861b88886c7751bd0a32b75fda2d0688455b0ef8106d2f77aef48293afa8"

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

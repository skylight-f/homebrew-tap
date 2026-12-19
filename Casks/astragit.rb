cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.54"
  sha256 arm:   "3f7b20b517324e563d083c35478165df881d596bb32fc4d24dc7f102b9fdbea5",
         intel: "904cf56928c0b3c8fb1b9110712358a8dd5a67987c40b982c4ebe3c05b27464d"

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

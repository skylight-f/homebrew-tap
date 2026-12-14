cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.50"
  sha256 arm:   "17d8471a82ff60c478c2e4443f37b1d9da140978ca219273b9f116f2c7546032",
         intel: "9c674900cb0959269420bfe91c8e4ee4e7b0c1b057e23d673b7564d2c8f9850c"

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

cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.63"
  sha256 arm:   "507b89dc10c859e5bc8eefe499b85ef377090b2eff58be47d8a0ca19cedd63b8",
         intel: "e5a587883e01a016b4e74c47515b0cae786892b9e3b6cbc6fd9283f458dc4c0a"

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

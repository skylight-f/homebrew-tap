cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.56"
  sha256 arm:   "13feed979fb968a3c0156ce10c27d04c828f34190cdc0a6491ea7d876df10de9",
         intel: "02f0b993d6bacb1de6b0f8013fd245230b77ba6488bdac1e637b6c462cf715c4"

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

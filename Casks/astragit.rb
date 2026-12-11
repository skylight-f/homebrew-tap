cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.49"
  sha256 arm:   "5a0eb59bc3f4f6b0935d34f2888c57025076fe601d90ccf772e8ab64abdd7877",
         intel: "d54c1835b6d8c0f00201933aeee02dacca47b7b394934b52b7b1b700e309cd50"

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

cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.58"
  sha256 arm:   "5f0c02d62d49fa76f62e47f47fb268c8ab6937c60fee753ed5405e8c32f2d456",
         intel: "9d1bc3af38cb2bc085413ebfecf5a4dab222bdb1f0e10c493e47150d11f9be5e"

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

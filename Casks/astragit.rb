cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.53"
  sha256 arm:   "c877f3c5e26da2a4b24663ee152879e5aacf73ea9d0c704c2284cdbae28e471a",
         intel: "f2b54e99823c4f595cd471fad9fefeeb87075df965a312a102832b8000258d1c"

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

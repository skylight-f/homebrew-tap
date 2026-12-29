cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.66"
  sha256 arm:   "244b3cfd788494ab425e2dc872d3e47e662221465c3f592c438d4e3ce78a700b",
         intel: "8847f27863393580c30a5e05edb51abe3b9c7e40eb92ef5291c4334df0e56198"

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

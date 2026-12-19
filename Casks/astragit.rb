cask "astragit" do
  arch arm: "arm64", intel: "x64"

  version "0.1.52"
  sha256 arm:   "6173d4ed1d4804f9fc29475a5187036e8d5e44972b670bfe44387646996642c1",
         intel: "478d75a29f743e085a8077ef57054c8a9cf6c85ad5a422cf4d83bb6df387a7f0"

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

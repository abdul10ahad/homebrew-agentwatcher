cask "agentwatcher" do
  version "1.0.10"
  sha256 "859dc126fc0d3c4de442b0994f976d0d6ae349202d03a25f48fac10ffd927ea6"

  url "https://github.com/abdul10ahad/homebrew-agentwatcher/releases/download/v#{version}/AgentWatcher-#{version}.zip"
  name "AgentWatcher"
  desc "Keeps the computer awake while AI coding agents work, lid closed too"
  homepage "https://abdul10ahad.github.io/homebrew-agentwatcher/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Sparkle updates it in place; brew upgrade would run the uninstall below and drop lid closed mode
  auto_updates true
  depends_on macos: :sonoma

  app "AgentWatcher.app"

  uninstall quit:   "com.abdulahad.AgentWatcher",
            delete: "/etc/sudoers.d/agentwatcher"

  zap trash: [
    "~/Library/Caches/com.abdulahad.AgentWatcher",
    "~/Library/Preferences/com.abdulahad.AgentWatcher.plist",
  ]
end

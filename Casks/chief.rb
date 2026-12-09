cask "chief" do
  version "0.1.42"
  sha256 "3417c4854eae25417c9e7452151017af8b54e8a75151ff9060edd83518b59dce"

  url "https://github.com/carloscardona/chief/releases/download/v#{version}/Chief-#{version}.dmg"
  name "Chief"
  desc "AI chief of staff that runs a team of agents on your work"
  homepage "https://github.com/carloscardona/chief"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Chief.app"

  uninstall quit: "local.chief.app"

  zap trash: [
    "~/.chief",
    "~/.chief-backups",
    "~/Library/Caches/local.chief.app",
    "~/Library/HTTPStorages/local.chief.app",
    "~/Library/LaunchAgents/local.chief.plist",
    "~/Library/Preferences/local.chief.app.plist",
    "~/Library/Saved Application State/local.chief.app.savedState",
    "~/Library/WebKit/local.chief.app",
  ]
end

cask "life-dashboard" do
  version "1.0.1-beta"
  sha256 "e747f3a6c75a5ba1936b765ab1bfcae0f900d9de9b209a30ac58f0ce987eb666"

  url "https://github.com/joeysayshi/life-dashboard-app/releases/download/v#{version}/Life-Dashboard-mac.zip"
  name "Life Dashboard"
  desc "Your whole day on one Mac screen, with Joey, an AI assistant"
  homepage "https://github.com/joeysayshi/life-dashboard-app"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Life Dashboard.app"

  zap trash: [
    "~/Library/Application Support/LifeDashboard",
    "~/Library/Preferences/com.joey.LifeDashboard.plist",
  ]

  caveats <<~EOS
    Life Dashboard isn't notarised yet. The first time, right-click it in
    Applications and choose Open, then Open again.
  EOS
end

cask "paneshot" do
  version "2.7.0"
  sha256 "f1183feb00a123038c7f6f2a0be50f5755d8b0b3ca75ae916c8734e0d2add13d"

  url "https://download.paneshot.com/Paneshot-#{version}.dmg"
  name "Paneshot"
  desc "Menu-bar screenshot tool for fast, private handoff to apps and coding agents"
  homepage "https://paneshot.com/"

  livecheck do
    url "https://download.paneshot.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Paneshot.app"

  zap trash: [
    "~/Library/Application Support/com.paneshot.app",
    "~/Library/Caches/com.paneshot.app",
    "~/Library/Caches/com.paneshot.app.sparkle",
    "~/Library/HTTPStorages/com.paneshot.app",
    "~/Library/Preferences/com.paneshot.app.plist",
    "~/Library/WebKit/com.paneshot.app",
  ]
end

cask "paneshot" do
  version "2.6.2"
  sha256 "6cae53d8e5c1bbe426cc2ab57210ff3bc15b847461340079a92bbf65aaa5540e"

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

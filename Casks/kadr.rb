cask "kadr" do
  version "0.2.0"
  sha256 "2cac41e1dec0e2b58666d02985ced5535248b9422ebfcd63377b7d2c6c5250e0"

  url "https://github.com/VaheM27/kadr-app/releases/download/v#{version}/Kadr-#{version}.dmg",
      verified: "github.com/VaheM27/kadr-app/"
  name "Kadr"
  desc "Menu-bar screen recorder"
  homepage "https://vahem27.github.io/kadr-app/"

  livecheck do
    url "https://vahem27.github.io/kadr-app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Kadr.app"

  zap trash: [
    "~/Library/Caches/app.kadr.recorder",
    "~/Library/HTTPStorages/app.kadr.recorder",
    "~/Library/Logs/Kadr.log",
    "~/Library/Preferences/app.kadr.recorder.plist",
  ]

  caveats <<~EOS
    Kadr isn't notarized by Apple yet. If macOS blocks the first launch, open
    System Settings → Privacy & Security and click "Open Anyway" next to Kadr.
    Then allow Screen & System Audio Recording when asked.
  EOS
end

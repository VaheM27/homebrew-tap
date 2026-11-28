cask "kadr" do
  version "0.2.2"
  sha256 "71d42971aa7844aabd5eb432e9d09712ccd40cecad65285683debfcc61e6e5b6"

  url "https://github.com/VaheM27/kadr-app/releases/download/v#{version}/Kadr-#{version}.dmg"
  name "Kadr"
  desc "Menu-bar screen recorder"
  homepage "https://vahem27.github.io/kadr-app/"

  livecheck do
    url "https://vahem27.github.io/kadr-app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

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

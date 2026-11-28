cask "kadr" do
  version "0.2.1"
  sha256 "f640f3527bd7dd0f525795e297754dc3d0e82b7275b34a0821670ea578c6d514"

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

cask "ascii-reef" do
  version "1.5.0"
  sha256 "356c5f4316876937d06ae5e881cd1f854369658869171c0ea254a223620b4525"

  url "https://github.com/a0s/ascii-reef/releases/download/v#{version}/AsciiReef.saver.zip"
  name "ASCII Reef"
  desc "Screen saver with a clownfish, a crab and an anemone drawn in text characters"
  homepage "https://github.com/a0s/ascii-reef"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  screen_saver "AsciiReef.saver"

  # Hosts left from the previous copy keep running its code until restarted.
  postflight_steps do
    terminate_process "legacyScreenSaver"
    terminate_process "WallpaperAgent"
  end

  uninstall_postflight_steps do
    terminate_process "legacyScreenSaver"
    terminate_process "WallpaperAgent"
  end

  zap trash: [
    "~/Library/Containers/com.apple.ScreenSaver.Engine.legacyScreenSaver/Data/Library/Application Support/com.a0s.AsciiReef",
    "~/Library/Containers/com.apple.ScreenSaver.Engine.legacyScreenSaver/Data/Library/Preferences/ByHost/com.a0s.AsciiReef.*.plist",
  ]
end

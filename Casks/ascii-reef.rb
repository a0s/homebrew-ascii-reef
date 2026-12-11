cask "ascii-reef" do
  version "1.7.0"
  sha256 "1409899c4acd49a455ff51185e5ab1f75ab15c3ec6aa41ac3949439c1d6b7d0d"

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

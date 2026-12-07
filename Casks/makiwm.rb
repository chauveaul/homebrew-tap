cask "makiwm" do
  version "0.2.0"
  sha256 "5035437b76351a6b1df86a086a62011c40cafcd56d83836f653411c7f930b633"

  url "https://github.com/chauveaul/makiwm/releases/download/v0.2.0/makiwm_0.2.0_darwin_arm64.app.zip"
  name "makiwm"
  desc "Niri-faithful scrollable-tiling window manager for macOS"
  homepage "https://github.com/chauveaul/makiwm"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "makiwm.app"
  binary "#{appdir}/makiwm.app/Contents/MacOS/makiwm"

  caveats <<~EOS
    Run once to check/grant macOS permissions and create ~/.config/makiwm/config.kdl:
      makiwm setup

    Launch makiwm.app from Spotlight/Applications or run `makiwm` in a terminal.
    Because it lives at /Applications/makiwm.app, macOS permissions stay tied to a stable path.
  EOS
end

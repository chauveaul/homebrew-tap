cask "makiwm" do
  version "0.2.1"
  sha256 "55bd61bb371faa63395993d87887072f95729da70eea4d31449de057e186c3fd"

  url "https://github.com/chauveaul/makiwm/releases/download/v0.2.1/makiwm_0.2.1_darwin_arm64.app.zip"
  name "makiwm"
  desc "Niri-faithful scrollable-tiling window manager for macOS"
  homepage "https://github.com/chauveaul/makiwm"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "makiwm.app"
  binary "#{appdir}/makiwm.app/Contents/MacOS/makiwm"

  caveats <<~EOS
    Run once to check/grant macOS permissions and create ~/.config/makiwm/config.kdl:
      makiwm setup

    Launch makiwm.app from Spotlight/Applications or run `makiwm` in a terminal.
    Because it lives at /Applications/makiwm.app, macOS permissions stay tied to a stable path.
  EOS
end

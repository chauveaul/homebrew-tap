cask "makiwm" do
  version "0.4.12"
  sha256 "00e0d1ba7ea7bdc8c78565d8f1b2194190c8df265b1b97e7b430d1d1103a9ab4"

  url "https://github.com/chauveaul/makiwm/releases/download/v#{version}/makiwm_#{version}_darwin_arm64.app.zip"
  name "makiwm"
  desc "Niri-faithful scrollable-tiling window manager"
  homepage "https://github.com/chauveaul/makiwm"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "makiwm.app"
  binary "#{appdir}/makiwm.app/Contents/MacOS/makiwm"

  # Re-sign with the user's self-signed makiwm-cert, if they created one, so macOS keeps
  # makiwm's permissions across upgrades. This deliberately stays a (deprecated) postflight
  # block: postflight_steps run in a sandbox that hides the keychain, so codesign there fails
  # with "makiwm-cert: no identity found". Revisit if Homebrew removes postflight.
  postflight do
    cert_check = system_command "/usr/bin/security",
                                args: ["find-identity", "-v", "-p", "codesigning"],
                                print_stderr: false
    if cert_check.success? && cert_check.stdout.include?('"makiwm-cert"')
      system_command "/usr/bin/codesign",
                     args: ["--force", "--deep", "--sign", "makiwm-cert",
                            "--identifier", "dev.chauveau.makiwm",
                            "#{appdir}/makiwm.app"]
    end
  end

  caveats <<~EOS
    Run once to check/grant macOS permissions and create ~/.config/makiwm/config.kdl:
      makiwm setup

    Launch makiwm.app from Spotlight/Applications or run `makiwm` in a terminal.

    To keep Accessibility and Input Monitoring across upgrades, run once:
      makiwm setup --sign
    It signs makiwm.app with a local certificate (`makiwm-cert`), and Homebrew
    re-signs with it on every upgrade. If permissions reset after an upgrade
    anyway, run the same command again.
  EOS
end

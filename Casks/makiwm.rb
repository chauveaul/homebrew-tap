cask "makiwm" do
  version "0.2.2"
  sha256 "073cb6a37a460ec6a1b9b45931704e621763b9a27ffeddf1b9eeb06ca3a7e5fb"

  url "https://github.com/chauveaul/makiwm/releases/download/v0.2.2/makiwm_0.2.2_darwin_arm64.app.zip"
  name "makiwm"
  desc "Niri-faithful scrollable-tiling window manager for macOS"
  homepage "https://github.com/chauveaul/makiwm"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "makiwm.app"
  binary "#{appdir}/makiwm.app/Contents/MacOS/makiwm"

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
    Tip: Create a self-signed Code Signing certificate named `makiwm-cert` in
    Keychain Access once and Homebrew will automatically re-sign makiwm.app on
    every upgrade so macOS TCC permissions persist permanently.
  EOS
end

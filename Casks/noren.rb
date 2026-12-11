cask "noren" do
  version "0.0.3"
  sha256 "f8871d16f810639df6de1c4274fe6340decdae07ae6c216ec66ac8795eee19b3"

  url "https://github.com/chauveaul/Noren/releases/download/v#{version}/noren_#{version}_darwin_arm64.app.zip"
  name "noren"
  desc "Waybar-compatible status bar"
  homepage "https://github.com/chauveaul/Noren"

  conflicts_with cask: "noren@beta"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Noren.app"
  binary "#{appdir}/Noren.app/Contents/MacOS/noren"

  # Re-sign with the user's "Noren Local Signing" certificate, if they made one
  # (scripts/signing-cert.sh), so macOS keeps Noren's permissions across upgrades. A
  # postflight block for the same reason as makiwm's: postflight_steps can't see the keychain.
  # The certificate is self-signed, so `find-identity -v` (valid only) would skip it.
  postflight do
    cert_check = system_command "/usr/bin/security",
                                args:         ["find-identity", "-p", "codesigning"],
                                print_stderr: false
    if cert_check.success? && cert_check.stdout.include?('"Noren Local Signing"')
      system_command "/usr/bin/codesign",
                     args: ["--force", "--sign", "Noren Local Signing", "#{appdir}/Noren.app"]
    end
  end

  uninstall launchctl: "dev.noren.bar",
            quit:      "io.github.chauveaul.noren"

  zap trash: [
    "~/Library/Application Support/noren",
    "~/Library/LaunchAgents/dev.noren.bar.plist",
  ]

  caveats <<~EOS
    noren reads ~/.config/noren/config.jsonc and style.css (waybar's format). Check them with:
      noren validate
      noren doctor

    Start it with `open -a Noren`; start it at login with `noren login-item enable`.

    The Wi-Fi name needs Location, and the tray needs Accessibility and Screen Recording.
    To keep those permissions across upgrades, make a local signing certificate once:
      curl -fsSL https://raw.githubusercontent.com/chauveaul/Noren/main/scripts/signing-cert.sh | sh
    then reinstall: brew reinstall --cask noren
  EOS
end

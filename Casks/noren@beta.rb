cask "noren@beta" do
  version "1.0.0-rc.2"
  sha256 "be5d247615ae27b253d5010d9004dbead5307b9f34a8c66852ff7c93fb273a1b"

  url "https://github.com/chauveaul/Noren/releases/download/v#{version}/noren_#{version}_darwin_universal.app.zip"
  name "noren"
  desc "Waybar-compatible status bar (release candidates)"
  homepage "https://github.com/chauveaul/Noren"

  # Release candidates are GitHub pre-releases (so `brew audit` notes it); livecheck follows
  # every tag, candidates included.
  livecheck do
    url "https://github.com/chauveaul/Noren.git"
    regex(/^v?(\d+(?:\.\d+)+(?:-rc\.\d+)?)$/i)
  end

  conflicts_with cask: "noren"
  depends_on macos: :ventura

  app "Noren.app"
  binary "#{appdir}/Noren.app/Contents/MacOS/noren"
  manpage "#{appdir}/Noren.app/Contents/Resources/man/noren.1"
  manpage "#{appdir}/Noren.app/Contents/Resources/man/noren-msg.1"
  manpage "#{appdir}/Noren.app/Contents/Resources/man/noren-migrate.1"
  manpage "#{appdir}/Noren.app/Contents/Resources/man/noren-theme.1"
  manpage "#{appdir}/Noren.app/Contents/Resources/man/noren.5"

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
    "~/Library/Logs/noren",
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

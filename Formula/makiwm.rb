# typed: false
# frozen_string_literal: true

class Makiwm < Formula
  desc "Niri-faithful scrollable-tiling window manager"
  homepage "https://github.com/chauveaul/makiwm"
  url "https://github.com/chauveaul/makiwm/releases/download/v0.4.10/makiwm_0.4.10_darwin_arm64.tar.gz"
  sha256 "07d25f5fb7ff6fe3f6ba5e1870621c2840d521191de455b27d2c35f1fff56a4e"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "makiwm"
    lib.install "libmakiwm_dock.dylib" if File.exist?("libmakiwm_dock.dylib")
  end

  service do
    run [opt_bin/"makiwm"]
    keep_alive true
    process_type :interactive
    log_path var/"log/makiwm.log"
    error_log_path var/"log/makiwm.err.log"
  end

  def caveats
    <<~EOS
      Run this once to check/grant macOS permissions and create your default config:
        makiwm setup

      Tip: For stable macOS permissions across upgrades, install the Cask instead:
        brew install --cask chauveaul/tap/makiwm
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/makiwm --version")
  end
end

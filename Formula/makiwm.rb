# typed: false
# frozen_string_literal: true

class Makiwm < Formula
  desc "Niri-faithful scrollable-tiling window manager"
  homepage "https://github.com/chauveaul/makiwm"
  url "https://github.com/chauveaul/makiwm/releases/download/v0.4.12/makiwm_0.4.12_darwin_arm64.tar.gz"
  sha256 "d7014f2a767f721f4e293a5dcd8c1301bd861a1db3cadec9a59b09dad89c9bf1"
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

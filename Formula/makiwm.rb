# typed: false
# frozen_string_literal: true

class Makiwm < Formula
  desc "Niri-faithful scrollable-tiling window manager for macOS"
  homepage "https://github.com/chauveaul/makiwm"
  version "0.2.4"
  license "GPL-3.0-or-later"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/chauveaul/makiwm/releases/download/v0.2.4/makiwm_0.2.4_darwin_arm64.tar.gz"
  sha256 "16b1189717d146ac1fb74340fdb475457c68ffb73288d0a934b68db200cf4375"

  def install
    bin.install "makiwm"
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

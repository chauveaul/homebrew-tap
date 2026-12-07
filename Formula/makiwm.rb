# typed: false
# frozen_string_literal: true

class Makiwm < Formula
  desc "Niri-faithful scrollable-tiling window manager for macOS"
  homepage "https://github.com/chauveaul/makiwm"
  version "0.1.1"
  license "GPL-3.0-or-later"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/chauveaul/makiwm/releases/download/v0.1.1/makiwm_0.1.1_darwin_arm64.tar.gz"
  sha256 "43f216fb59f25519cb5f128091efafce7a24460cb4aa8fa63cd69f2b68b58289"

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

      Start in the foreground:
        makiwm

      Or run as a background service:
        brew services start chauveaul/tap/makiwm

      Note: If running via `brew services`, grant Accessibility & Input Monitoring to:
        #{opt_bin}/makiwm
      makiwm hot-attaches automatically once enabled (no restart required).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/makiwm --version")
  end
end

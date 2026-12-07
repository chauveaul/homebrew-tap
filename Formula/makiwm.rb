# typed: false
# frozen_string_literal: true

class Makiwm < Formula
  desc "Niri-faithful scrollable-tiling window manager for macOS"
  homepage "https://github.com/chauveaul/makiwm"
  version "0.1.0"
  license "GPL-3.0-or-later"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/chauveaul/makiwm/releases/download/v0.1.0/makiwm_0.1.0_darwin_arm64.tar.gz"
  sha256 "ead0671e8d5595f9d1427eaf95d4c353555430bb85be42422824a7f691afd402"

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
      Grant Accessibility and Input Monitoring permissions to your terminal or:
        #{opt_bin}/makiwm

      (Screen Recording is also recommended for live Overview thumbnails.)

      Run a read-only check before starting live:
        makiwm --dry-run

      Start in the foreground:
        makiwm

      Or run as a background service:
        brew services start makiwm
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/makiwm --version")
  end
end

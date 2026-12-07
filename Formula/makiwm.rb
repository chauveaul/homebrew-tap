# typed: false
# frozen_string_literal: true

class Makiwm < Formula
  desc "Niri-faithful scrollable-tiling window manager"
  homepage "https://github.com/chauveaul/makiwm"
  url "https://github.com/chauveaul/makiwm/releases/download/v0.3.0/makiwm_0.3.0_darwin_arm64.tar.gz"
  sha256 "b179ca446a09149d130eafb27e6dd1245257fbdd9d202a404437d185bb72bb9c"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on :macos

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

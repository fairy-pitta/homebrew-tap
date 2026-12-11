# typed: false
# frozen_string_literal: true

class Ccswitch < Formula
  desc "Multi-account switcher for Claude Code"
  homepage "https://github.com/fairy-pitta/cc-account-switcher"
  url "https://github.com/fairy-pitta/cc-account-switcher/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "9caaa79d676abcb042c0adebf2ad30bc00d2e7e004a901e3517118155a5e74a8"
  license "MIT"

  depends_on "jq"

  def install
    bin.install "ccswitch.sh" => "ccs"
    # `ccs rate-setup` / `ccs statusline-setup` look for these next to the
    # script and then in <prefix>/share/ccswitch.
    pkgshare.install "hooks", "statusline"
  end

  test do
    system "#{bin}/ccs", "version"
  end
end

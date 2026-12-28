# typed: false
# frozen_string_literal: true

class Asccli < Formula
  desc "App Store Connect CLI — manage apps, versions, and screenshots from your terminal"
  homepage "https://github.com/tddworks/asc-cli"
  version "v0.19.4"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/tddworks/asc-cli/releases/download/v0.19.4/asc_v0.19.4_macOS_arm64"
    sha256 "db6d373373bcbb900a7d0df7f6174ec0a20970a9126f669fb2c23efad7fd7d36"
  end

  on_intel do
    url "https://github.com/tddworks/asc-cli/releases/download/v0.19.4/asc_v0.19.4_macOS_x86_64"
    sha256 "1c91ea377be1053e67692cf8919571391c7fd8e2a01bac83400b6c8947b0b0b4"
  end

  depends_on :macos

  def install
    binary = Hardware::CPU.arm? ? "asc_v0.19.4_macOS_arm64" : "asc_v0.19.4_macOS_x86_64"
    bin.install binary => "asc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end

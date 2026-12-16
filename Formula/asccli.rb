# typed: false
# frozen_string_literal: true

class Asccli < Formula
  desc "App Store Connect CLI — manage apps, versions, and screenshots from your terminal"
  homepage "https://github.com/tddworks/asc-cli"
  version "v0.19.3"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/tddworks/asc-cli/releases/download/v0.19.3/asc_v0.19.3_macOS_arm64"
    sha256 "2976f27664b317231ed346d63e626c5f59a03b484c442a69e5954bdcd6f8090b"
  end

  on_intel do
    url "https://github.com/tddworks/asc-cli/releases/download/v0.19.3/asc_v0.19.3_macOS_x86_64"
    sha256 "29940a48e7bb05bde1dfa5e1bac21332e1c235d7558c4aa71eaffbed60547dbc"
  end

  depends_on :macos

  def install
    binary = Hardware::CPU.arm? ? "asc_v0.19.3_macOS_arm64" : "asc_v0.19.3_macOS_x86_64"
    bin.install binary => "asc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end

# frozen_string_literal: true

# Generated from the verified akua-dev/akua v0.13.16 release manifest.
class Akua < Formula
  desc "CLI for building, deploying, and operating applications with Akua"
  homepage "https://docs.akua.dev"
  version "0.13.16"

  on_macos do
    on_arm do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.16/akua-v0.13.16-darwin-arm64.tar.gz"
      sha256 "c976bb1ac8268b0804f4e890a80b6431ebc8b58e7b4f831d63a3139c0e7ff57e"
    end
    on_intel do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.16/akua-v0.13.16-darwin-x64.tar.gz"
      sha256 "1def4df7de1f509b3827fe7f47657c10bb4acc0d12757dd8eaf20d22a49747a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.16/akua-v0.13.16-linux-arm64.tar.gz"
      sha256 "99be713543d38ca06c4cd668e7169773089cfdba12c728391c8b8143000b75d8"
    end
    on_intel do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.16/akua-v0.13.16-linux-x64.tar.gz"
      sha256 "8851df8efaabe395edfd337af25d49021c3fa205c742d96d01cadff066887245"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"akua"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akua --version")
    assert_match '"version"', shell_output("#{bin}/akua pkg version --json")
  end
end

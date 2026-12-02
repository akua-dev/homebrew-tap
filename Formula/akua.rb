# frozen_string_literal: true

# Generated from the verified akua-dev/akua v0.13.17 release manifest.
class Akua < Formula
  desc "CLI for building, deploying, and operating applications with Akua"
  homepage "https://docs.akua.dev"
  version "0.13.17"

  on_macos do
    on_arm do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.17/akua-v0.13.17-darwin-arm64.tar.gz"
      sha256 "c389cec17ae5bae25e13d7e759b600170abe525f152ddd6765928362cf2359f8"
    end
    on_intel do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.17/akua-v0.13.17-darwin-x64.tar.gz"
      sha256 "a165bf97542fe7d002fa790bae71799a8b6c1a38cc46c3a7ef93a2689e8f2af5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.17/akua-v0.13.17-linux-arm64.tar.gz"
      sha256 "1439cea73e60ca98b09940a459d9689bc54f14123e9de390bdfe8d86dba24b0f"
    end
    on_intel do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.17/akua-v0.13.17-linux-x64.tar.gz"
      sha256 "bf0fa07323ee7fe98a07a1c12549a27844b17af4c7f1903375cee0fab0dc0a8a"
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

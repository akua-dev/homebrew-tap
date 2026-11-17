# frozen_string_literal: true

# Generated from the verified akua-dev/akua v0.13.16 release manifest.
class Akuapkg < Formula
  desc "Cloud-native package build, transform, and preview toolkit"
  homepage "https://github.com/akua-dev/akua"

  on_macos do
    on_arm do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.16/akuapkg-v0.13.16-aarch64-apple-darwin.tar.gz"
      sha256 "4f0700aea6124960caa02a3452faaeb1f5d56f89b935914c48f5d0ce6a07a933"
    end
    on_intel do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.16/akuapkg-v0.13.16-x86_64-apple-darwin.tar.gz"
      sha256 "606daa6f0d4377142f307e33c61b68b8f7df2f649e3ba5a3470a8677745d73f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.16/akuapkg-v0.13.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "008db44bffd24deadc0c96951e26c6f4b869c94ad65d97b23e61d2ed67b74f82"
    end
    on_intel do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.16/akuapkg-v0.13.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9032021994dc1b719695f1d879705431bd65ac05606f6a0009210d8691c128d8"
    end
  end

  def install
    bin.install "akuapkg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akuapkg --version")
    system bin/"akuapkg", "init", "smoke"
    cd "smoke" do
      system bin/"akuapkg", "render"
      assert_predicate Pathname("deploy"), :directory?
      refute_empty Dir["deploy/**/*"]
    end
  end
end

# frozen_string_literal: true

# Generated from the verified akua-dev/akua v0.13.17 release manifest.
class Akuapkg < Formula
  desc "Cloud-native package build, transform, and preview toolkit"
  homepage "https://github.com/akua-dev/akua"

  on_macos do
    on_arm do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.17/akuapkg-v0.13.17-aarch64-apple-darwin.tar.gz"
      sha256 "ae34fc14adf2a50a1756e7989ace1c7179495bec7cceea07956aaeaf43af643d"
    end
    on_intel do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.17/akuapkg-v0.13.17-x86_64-apple-darwin.tar.gz"
      sha256 "ac11317079c1521573ff1b1fbb5267a1233f2fce28834bd62d54d8745d9081ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.17/akuapkg-v0.13.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eded1fcce756caccb4e6987b65b181d98dd0a26609f60040fc1bd725741610fb"
    end
    on_intel do
      url "https://github.com/akua-dev/akua/releases/download/v0.13.17/akuapkg-v0.13.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b7f310a1a03e56c4c6ca2e0c5f7f32cade933c910f2e1d5920a42022254bea3"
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
